From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: VS Code ext in update script
Date: Tue, 10 Feb 2026 17:35:20 +0000
Message-ID: <476372.c3879682213@nixpkgs.nixlore.dev>
In-Reply-To: <476372@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372#issuecomment-3879682213
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh gotcha. As I mentioned in the PR description, I ran this command to test the update script:

```sh
nix-shell maintainers/scripts/update.nix --argstr package wasm-language-tools
```

For instance, I tried it again just now on cdc83433c00d55863b2029ece56068bd952bf9bf and it updated `pkgs/by-name/wa/wasm-language-tools/package.nix` to v0.9.0 and also updated `pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix` to v1.17.0. I'm assuming this means that @r-ryantm would put both of those into a single commit?

@SuperSandro2000 or is there some other test you wanted me to try instead?
