From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciijump: init at 1.0.2_beta-12
Date: Sat, 04 Oct 2025 10:34:23 +0000
Message-ID: <446693.rc2403899940@nixpkgs.nixlore.dev>
In-Reply-To: <446693.rc2403423390@nixpkgs.nixlore.dev>
References: <446693@nixpkgs.nixlore.dev> <446693.rc2403423390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446693#discussion_r2403899940
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciijump/package.nix b/pkgs/by-name/as/asciijump/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postInstall = ''
> +    rm -rf $out/var
> +  '';
> +
> +  meta = {
> +    description = "Small and funny ASCII-art game about ski jumping";
> +    homepage = "https://salsa.debian.org/games-team/asciijump";

In my opinion, the current homepage is slightly more useful, and we pull all Debian patches, so this is more of a Debian flavor asciijump than the pure original.
