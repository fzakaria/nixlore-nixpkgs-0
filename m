From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 02:36:24 +0000
Message-ID: <427615.rc2230012901@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2230012901
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    install -m 0755 -d "$out/share/doc/dict-gcide";
> +    install -m 0644 -t "$out/share/doc/dict-gcide/" "${gcide.out}"/{README,INFO,pronunc.txt};
> +  '';
> +
> +  meta = {
> +    description = "GNU version of the Collaborative International Dictionary of English for dictd et al";
> +    homepage = "https://deb.debian.org/debian/pool/main/d/${pname}";

Homepage most likely should be https://gcide.gnu.org.ua/, not the debian file listing page of the GCIDE package
