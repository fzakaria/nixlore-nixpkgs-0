From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Thu, 23 Jul 2026 12:47:54 +0000
Message-ID: <542689.rc3638178094@nixpkgs.nixlore.dev>
In-Reply-To: <542689.rc3598532738@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.rc3598532738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3638178094
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -1,48 +1,54 @@
> [...]
> +  nim,
> +  useSystemNim ? true,
> +}:
> +buildNimPackage (finalAttrs: {
> +
> +  pname = "nimble";
> +  version = "0.24.1";
> +

I was just asking I have never seen anyone do this, but this is not a blocking change and you can feel free to resolve this.
