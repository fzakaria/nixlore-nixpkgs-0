From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 05 May 2026 16:33:58 +0000
Message-ID: <515744.c4381171524@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#issuecomment-4381171524
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, addressed the requested ComfyUI packaging changes in a0ba005a191e0cdabbf409bde47d73c717b40fa4:

- adapted `comfyui` to `python3Packages.buildPythonApplication`
- moved the large inline substitutions into a local patch file

Local validation passed with `nix fmt pkgs/by-name/co/comfyui/package.nix`, `nix build -L --impure --expr 'let pkgs = import ./. {}; in pkgs.comfyui'`, and the existing `comfyui` install checks.
