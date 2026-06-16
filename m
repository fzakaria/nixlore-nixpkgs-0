From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.8.4-10522
Date: Tue, 16 Jun 2026 05:20:10 +0000
Message-ID: <509379.rc3418305283@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.55967f022c34@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.55967f022c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3418305283
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "v2.4.8.3-10521";
> +  pname = "ltfs";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    tag = finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
