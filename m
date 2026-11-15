From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Sun, 15 Nov 2026 14:11:43 +0000
Message-ID: <580724.c6895739443@nixpkgs.nixlore.dev>
In-Reply-To: <580724@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#issuecomment-6895739443
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guyc@nixos ~/nixpkgs (refactor-ollama)> nix eval --impure --raw --expr 'let pkgs = import ./. { system = "x86_64-linux"; config.allowUnfree = true; }; in (pkgs.ollama-cuda.override { cudaArches = [ "sm_86" ]; }).drvPath'
/nix/store/q2ias09rlg35hvxwz1nnazbfbar867iz-ollama-0.40.16.drv
