From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-webhook: init at 0.2.0
Date: Sat, 25 Oct 2025 08:36:22 +0000
Message-ID: <454040.rc2462666583@nixpkgs.nixlore.dev>
In-Reply-To: <454040.patch.bcfb9e6fadfb@nixpkgs.nixlore.dev>
References: <454040@nixpkgs.nixlore.dev> <454040.patch.bcfb9e6fadfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454040#discussion_r2462666583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-webhook/package.nix b/pkgs/by-name/gh/gh-webhook/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "gh-webhook";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cli";
> +    repo = "gh-webhook";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
