From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 06 Apr 2026 09:13:55 +0000
Message-ID: <507060.rc3038731856@nixpkgs.nixlore.dev>
In-Reply-To: <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3038731856
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kloak";
> +  version = "0.6.9-1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Whonix";
> +    repo = "kloak";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
