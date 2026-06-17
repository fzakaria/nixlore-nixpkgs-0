From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Wed, 17 Jun 2026 16:53:08 +0000
Message-ID: <530494.rc3429990782@nixpkgs.nixlore.dev>
In-Reply-To: <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev> <530494.patch.70918cd6a9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#discussion_r3429990782
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flintc/package.nix b/pkgs/by-name/fl/flintc/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "flintc";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "flint-lang";
> +    repo = "flintc";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "75fcedf31ccacd26733ed5a5ae19b6ab410ce3aa256bcf79ed8678d8362897a4";

```suggestion
    sha256 = ""sha256-R4AFvjn3qjg9+p4uJ343GPjix+UwkyWDNy2Eit+BOOs=;
```
