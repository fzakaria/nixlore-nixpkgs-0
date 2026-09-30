From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance-agent: init at 0.1.0
Date: Wed, 30 Sep 2026 08:33:20 +0000
Message-ID: <568524.rc4142529731@nixpkgs.nixlore.dev>
In-Reply-To: <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
References: <568524@nixpkgs.nixlore.dev> <568524.patch.c1008018a988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568524#discussion_r4142529731
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glance-agent/package.nix b/pkgs/by-name/gl/glance-agent/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0-unstable-2025-10-03";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "glanceapp";
> +    repo = "agent";
> +    rev = "fc8571e85ac379ae4530a6f123cdbfde505f657f";

```suggestion
    tag = "v${finalAttrs.version}";
```
(The v0.1.0 tag is the same revision)
