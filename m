From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-lang: init at 0.3.1
Date: Wed, 28 Jan 2026 12:06:06 +0000
Message-ID: <484620.rc2736335401@nixpkgs.nixlore.dev>
In-Reply-To: <484620.patch.906cde1a0e9f@nixpkgs.nixlore.dev>
References: <484620@nixpkgs.nixlore.dev> <484620.patch.906cde1a0e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484620#discussion_r2736335401
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t-/t-lang/package.nix b/pkgs/by-name/t-/t-lang/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = {
> +    description = "Text processing language and utility";
> +    longDescription = ''
> +      T is a concise language for manipulating text, replacing common usage
> +      patterns of Unix utilities like grep, sed, cut, awk, sort, and uniq.
> +    '';
> +    homepage = "https://github.com/alecthomas/t";
> +    license = lib.licenses.unlicense;

```suggestion
    license = lib.licenses.mit;
```
See:
> https://github.com/alecthomas/t/blob/master/COPYING
