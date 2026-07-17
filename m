From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-mcp: init at 1.21.0
Date: Fri, 17 Jul 2026 15:18:51 +0000
Message-ID: <542962.rc3604231312@nixpkgs.nixlore.dev>
In-Reply-To: <542962.patch.5f258de0c5eb@nixpkgs.nixlore.dev>
References: <542962@nixpkgs.nixlore.dev> <542962.patch.5f258de0c5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542962#discussion_r3604231312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-mcp/package.nix b/pkgs/by-name/pd/pdf-mcp/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "pdf-mcp";
> +  version = "1.21.0";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  disabled = python3Packages.pythonOlder "3.11";

We don't support that version anyhow and python3Packages is 3.14 currently, so please drop
