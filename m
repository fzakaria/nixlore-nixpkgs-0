From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add ghidralib
Date: Sun, 18 Jan 2026 21:52:33 +0000
Message-ID: <481428.rc2702753333@nixpkgs.nixlore.dev>
In-Reply-To: <481428.patch.c45a96286d3e@nixpkgs.nixlore.dev>
References: <481428@nixpkgs.nixlore.dev> <481428.patch.c45a96286d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481428#discussion_r2702753333
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidralib/default.nix b/pkgs/tools/security/ghidra/extensions/ghidralib/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGhidraScripts,
> +}:
> +buildGhidraScripts {
> +  pname = "GhidraLib";
> +  version = "unstable-2024-12-26";

The commit this is using is from `2025-10-31`. 

```suggestion
  version = "unstable-2025-10-31";
```
