From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Wed, 19 Aug 2026 14:04:37 +0000
Message-ID: <543239.rc3813681969@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3813681969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +          cd "$out"/share/latexml-oxide
> +          "$out"/bin/latexml_oxide --init=plain.tex
> +          "$out"/bin/latexml_oxide --init=latex.ltx
> +        )
> +      '';
> +
> +  meta = {
> +    description = "A TeX to XML/HTML/ePub converter: a LaTeXML reimplementation in Rust";

```suggestion
    description = "TeX to XML/HTML/ePub converter: a LaTeXML reimplementation in Rust";
```
