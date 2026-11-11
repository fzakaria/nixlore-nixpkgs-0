From: "Bazinga9000" <Bazinga9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 1.1.0 -> 2.3.0; deadlock-mod-manager-cef: init
Date: Wed, 11 Nov 2026 19:30:07 +0000
Message-ID: <576813.c6805313910@nixpkgs.nixlore.dev>
In-Reply-To: <576813@nixpkgs.nixlore.dev>
References: <576813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576813#issuecomment-6805313910
X-GitHub-Login: Bazinga9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying this PR locally and getting the following error when trying to start the mod manager:
```
[GPU Compat] Checking if WebKit DMA-BUF workaround should be enabled
[GPU Compat] Reading state file: /home/bazinga/.local/share/dev.stormix.deadlock-mod-manager/state.json
[GPU Compat] Setting value: 'auto'
[GPU Compat] Auto-detecting NVIDIA on wayland...
[GPU Compat] Displays are driven by ["i915", "nvidia"]
[GPU Compat] Enabling WebKit workaround for NVIDIA + Wayland compatibility

thread 'main' (3868) panicked at /build/deadlock-mod-manager-2.1.1-vendor/source-registry-0/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Unsure if this is on my side or the PR's side, but the current version in unstable did not have this issue, so I'm reporting here just in case.
