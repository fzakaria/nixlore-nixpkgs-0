From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuklear: init at 4.13.3
Date: Mon, 19 Oct 2026 05:56:06 +0000
Message-ID: <575813.rc4310739886@nixpkgs.nixlore.dev>
In-Reply-To: <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
References: <575813@nixpkgs.nixlore.dev> <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575813#discussion_r4310739886
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuklear/package.nix b/pkgs/by-name/nu/nuklear/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Immediate-Mode-UI";
> +    repo = "Nuklear";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    sha256 = "1dcdp57p2rfw12pxy0rim6wnc092n35rdyiil7a2jl7xbmnzqr7a";

```suggestion
    hash = "sha256-6mT8bV39UCnUoTH6lsuwIgFmuakxA9+vCNxlcU+5jbU=";
```
