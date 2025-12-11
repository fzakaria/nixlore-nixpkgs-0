From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Thu, 11 Dec 2025 04:59:17 +0000
Message-ID: <469503.c3640124791@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3640124791
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are theoretical alternatives to #271037 though:
1. Change wrapQtAppsHook so it includes wrapGAppsHook flags by default
2. Build Qt without gtk3. It won't use GTK dialog but won't crash as well
