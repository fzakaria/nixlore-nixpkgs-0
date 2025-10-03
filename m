From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciijump: init at 1.0.2_beta-12
Date: Fri, 03 Oct 2025 21:37:49 +0000
Message-ID: <446693.rc2403423390@nixpkgs.nixlore.dev>
In-Reply-To: <446693.patch.bcd881808dee@nixpkgs.nixlore.dev>
References: <446693@nixpkgs.nixlore.dev> <446693.patch.bcd881808dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446693#discussion_r2403423390
X-GitHub-Login: marcin-serwin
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

The original homepage is down but still accessible via web archive, I think it's better suited than the debian fork.
```suggestion
    homepage = "https://web.archive.org/web/20060111164811/http://asciijump.prv.pl:80/";
```
