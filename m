From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 05:34:37 +0000
Message-ID: <534826.rc3479350066@nixpkgs.nixlore.dev>
In-Reply-To: <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.patch.754778ec9148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3479350066
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +    xz
> +    gnupg
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "bisq";
> +      exec = "bisq";

Oh and I forgot, these should refer to `$out/bin/bisq` and `$out/bin/bisq-hidpi` for the below
