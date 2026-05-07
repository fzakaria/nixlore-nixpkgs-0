From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zapp
Date: Thu, 07 May 2026 07:17:45 +0000
Message-ID: <515143.rc3199588353@nixpkgs.nixlore.dev>
In-Reply-To: <515143.patch.11a88ed4561e@nixpkgs.nixlore.dev>
References: <515143@nixpkgs.nixlore.dev> <515143.patch.11a88ed4561e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515143#discussion_r3199588353
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "zapp";
> +  version = "1.0.0";
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
