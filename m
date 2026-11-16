From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Mon, 16 Nov 2026 10:24:18 +0000
Message-ID: <580724.r5918427544@nixpkgs.nixlore.dev>
In-Reply-To: <580724@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#pullrequestreview-5918427544
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the rebase and fixes — `ollama-cpu` (`0.40.16`) builds and `.override` forwarding works now. Given `pkgs/by-name/README.md` (and `@prusnak`'s question), I'd keep the four `callPackage` lines in `all-packages.nix` and just land the `ollama/package.nix` changes, or add `# nixpkgs-update: no auto update` + `meta.position` re-anchoring (like `llama-cpp-cuda`) if you want to keep them in `by-name`.
