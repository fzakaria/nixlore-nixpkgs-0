From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance-agent: init at 0.1.0
Date: Wed, 30 Sep 2026 08:31:33 +0000
Message-ID: <568524.rc4142512447@nixpkgs.nixlore.dev>
In-Reply-To: <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
References: <568524@nixpkgs.nixlore.dev> <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568524#discussion_r4142512447
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glance-agent/package.nix b/pkgs/by-name/gl/glance-agent/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-eNhOelHR3EB3RWWMe7fG6vklgADX7XFy6QMI4Lfr8oM=";
> +  };
> +
> +  vendorHash = "sha256-vjcyZctfgnAhzFEF0c+GhtWQqa4gVvLLj0E3sCLS0RE=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion

```
nit: `-s` implies `-w`
