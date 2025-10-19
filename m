From: "mathmul" <mathmul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.3 -> 0.9.4
Date: Sun, 19 Oct 2025 09:48:43 +0000
Message-ID: <453412.c3419531606@nixpkgs.nixlore.dev>
In-Reply-To: <453412@nixpkgs.nixlore.dev>
References: <453412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453412#issuecomment-3419531606
X-GitHub-Login: mathmul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to contribute for the first time, so I learned how and calculated the hashes, only to find out this PR already exists, but is just not yet merged to master. Under "Thing done" I see it was only built on classic Linux. How can I help to check another checkbox? Is it enough to tell you that I have built it on Apple Silicon (Macbook Pro M4pro) successfully? Or is the final few lines of the console output enough?
```bash
...
   Compiling uv v0.9.4 (/private/tmp/nix-build-uv-0.9.4.drv-0/source/crates/uv)
    Finished `release` profile [optimized] target(s) in 5m 43s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 5 minutes 44 seconds
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-uv-0.9.4.drv-0/ in /nix/store/nsbak5r3v86xs44synzks2i6iknadbc6-uv-0.9.4...
patching script interpreter paths in /nix/store/nsbak5r3v86xs44synzks2i6iknadbc6-uv-0.9.4
stripping (with command strip and flags -S) in  /nix/store/nsbak5r3v86xs44synzks2i6iknadbc6-uv-0.9.4/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.9.4 in the output of the command /nix/store/nsbak5r3v86xs44synzks2i6iknadbc6-uv-0.9.4/bin/uv --version
uv 0.9.4
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/nsbak5r3v86xs44synzks2i6iknadbc6-uv-0.9.4
➜  ./result/bin/uv --version
uv 0.9.4
```
Or do you need entire output? Or I cannot do anything to help?

The hashes I calculated are the same as in this PR.
