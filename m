From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0xffff: init at 0.10
Date: Sun, 17 Aug 2025 22:03:53 +0000
Message-ID: <434440.rc2281036682@nixpkgs.nixlore.dev>
In-Reply-To: <434440.patch.6c6fdfe3d869@nixpkgs.nixlore.dev>
References: <434440@nixpkgs.nixlore.dev> <434440.patch.6c6fdfe3d869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434440#discussion_r2281036682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0xffff/package.nix b/pkgs/by-name/_0/_0xffff/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "pali";
> +    repo = finalAttrs.pname;
> +    tag = finalAttrs.version;
> +    hash = "sha256-RTpiH6OpC1hRbhLW5Em01oDQdpAZ/mfggCDLSUzOC9s=";
> +  };
> +

```suggestion

  strictDeps = true;

```
