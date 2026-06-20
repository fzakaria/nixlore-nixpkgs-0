From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: update to emacs-mac-30.2.1 for macOS 26 stability
Date: Sat, 20 Jun 2026 19:46:08 +0000
Message-ID: <533393.rc3447405935@nixpkgs.nixlore.dev>
In-Reply-To: <533393.rc3447147646@nixpkgs.nixlore.dev>
References: <533393@nixpkgs.nixlore.dev> <533393.rc3447147646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533393#discussion_r3447405935
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -146,14 +146,9 @@ in
>      pname = "emacs-mac";
>      version = "30.2.50";

tbh I would leave it as is. The maintainer indicated that there will be a significant  update in the near future. We can  tackle tag naming once this has landed and we will be forced to adjust anyway.
