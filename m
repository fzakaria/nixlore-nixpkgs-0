From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapgoose: fix to work on any unix platform
Date: Sat, 11 Apr 2026 15:51:00 +0000
Message-ID: <508164.rc3068235036@nixpkgs.nixlore.dev>
In-Reply-To: <508164.patch.6b01c424537e@nixpkgs.nixlore.dev>
References: <508164@nixpkgs.nixlore.dev> <508164.patch.6b01c424537e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508164#discussion_r3068235036
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imapgoose/package.nix b/pkgs/by-name/im/imapgoose/package.nix
> @@ -44,9 +44,10 @@ buildGoModule rec {
>      homepage = "https://git.sr.ht/~whynothugo/ImapGoose";
>      changelog = "https://git.sr.ht/~whynothugo/ImapGoose/refs/v${version}";
>      license = lib.licenses.isc;
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;
>      mainProgram = "imapgoose";
>      maintainers = with lib.maintainers; [
> +      philocalyst

Please make this in another commit.
