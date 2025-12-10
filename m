From: "bakirtzisg" <bakirtzisg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Wed, 10 Dec 2025 06:22:14 +0000
Message-ID: <469503.c3635576747@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3635576747
X-GitHub-Login: bakirtzisg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now you can subvert this problem by running `env QT_QPA_PLATFORMTHEME=generic QT_STYLE_OVERRIDE=fusion kdenlive`.
