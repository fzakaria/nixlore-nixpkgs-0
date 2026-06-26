From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 07:09:13 +0000
Message-ID: <534826.rc3479736272@nixpkgs.nixlore.dev>
In-Reply-To: <534826.rc3479350066@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.rc3479350066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3479736272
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

Hmmm, good question, don't have an answer to that. Seems many packages do just use the name, and there's a few that patch an existing `.desktop` file to use `$out/bin`. It's possible I was thinking of what you need to do for systemd units, I think those require a full path.
Anyways, this seems to work fine, so, nevermind! :P
