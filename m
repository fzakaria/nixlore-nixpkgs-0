From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3.pkgs.slob: 0-unstable-20{20-06-26 -> 24-04-19}
Date: Sun, 28 Dec 2025 19:39:28 +0000
Message-ID: <454973.rc2649889927@nixpkgs.nixlore.dev>
In-Reply-To: <454973.patch.74c564e9a579@nixpkgs.nixlore.dev>
References: <454973@nixpkgs.nixlore.dev> <454973.patch.74c564e9a579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454973#discussion_r2649889927
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slob/package.nix b/pkgs/by-name/sl/slob/package.nix
> @@ -0,0 +1,5 @@
> +{
> +  python3,
> +}:
> +
> +python3.pkgs.toPythonApplication python3.pkgs.slob

```suggestion
python3Packages.toPythonApplication python3Packages.slob
```

https://github.com/NixOS/nixpkgs/issues/211340
