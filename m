From: "fdinel" <fdinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Tue, 16 Dec 2025 14:15:38 +0000
Message-ID: <469503.c3660764114@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3660764114
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until fixed, I resort to a shell script running:
> QT_QPA_PLATFORMTHEME=generic QT_STYLE_OVERRIDE=fusion kdenlive

as suggested by @bakirtzisg [above](#issuecomment-3635576747).
