From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Fri, 16 Oct 2026 07:36:15 +0000
Message-ID: <562711.c6210523709@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-6210523709
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.2.0 released and with that @karol-broda's patch is no longer needed

I'll leave a small todo to myself for later:

- package and test it for both aarch64 and x86_64 macos
- make a PR to upstream with that Linux AArch64 export preset
- finally figure out and write that godot-mono PR (https://github.com/NixOS/nixpkgs/pull/563053#issuecomment-5681144451)
- port `rhythia-legacy` and figure out the naming for it (`rhythia-legacy` / `soundspaceplus` / `sound-space-plus`? different name for the binary and package?)
- figure out if the legacy client can even be built for `aarch64-linux` (they have 3 godot addons with binaries inside that I don't yet know how to build)
- figure out the legacy client's licensing, the old PR did `[ mit unfree ]` but I'm not sure whether unfree is even needed
