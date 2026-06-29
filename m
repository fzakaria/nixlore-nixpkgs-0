From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kermit-terminal: migrate to pcre2
Date: Mon, 29 Jun 2026 05:56:37 +0000
Message-ID: <532565.rc3489572331@nixpkgs.nixlore.dev>
In-Reply-To: <532565.patch.eaa2469ee185@nixpkgs.nixlore.dev>
References: <532565@nixpkgs.nixlore.dev> <532565.patch.eaa2469ee185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532565#discussion_r3489572331
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kermit-terminal/package.nix b/pkgs/by-name/ke/kermit-terminal/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>    cmake,
>    gtk3,
> -  pcre,
> +  pcre2,

Is this actually necessary? Upstream does not mention pcre at all, and it builds/runs perfectly fine without any pcre.
```suggestion
```
