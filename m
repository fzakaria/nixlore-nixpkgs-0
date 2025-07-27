From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 16:45:58 +0000
Message-ID: <428872.rc2234055884@nixpkgs.nixlore.dev>
In-Reply-To: <428872.patch.66e035f4117b@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.patch.66e035f4117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234055884
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -4,87 +4,109 @@
> [...]
> +      scripts/grabber.py \
> +      doc/sphinx/*.sh.in
>    '';
>  
>    outputs = [
>      "out"
>      "doc"
> -    "man"

I believe you should be able to bring this back if you add `"--mandir=\${man}/share/man"` to your `mesonFlags`
