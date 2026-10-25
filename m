From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-proxy: use mcp_1
Date: Sun, 25 Oct 2026 16:26:51 +0000
Message-ID: <578877.rc4371514119@nixpkgs.nixlore.dev>
In-Reply-To: <578877.patch.bc0fdd1e2b3f@nixpkgs.nixlore.dev>
References: <578877@nixpkgs.nixlore.dev> <578877.patch.bc0fdd1e2b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578877#discussion_r4371514119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
> @@ -15,11 +23,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-o2qQX1GnU6sxYCxhb0absGrgTq4fYRV4rFZExm/BwvU=";
>    };
>  
> +  __structuredAttrs = true;

```suggestion
```
That's the default for Python packages.
