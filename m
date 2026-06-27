From: "korih" <korih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift: init at 0.4.3
Date: Sat, 27 Jun 2026 04:07:19 +0000
Message-ID: <535471.c4815154743@nixpkgs.nixlore.dev>
In-Reply-To: <535471@nixpkgs.nixlore.dev>
References: <535471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535471#issuecomment-4815154743
X-GitHub-Login: korih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all your feedback! I went with your suggestion of using the hook with the flag and I ran the `nixpkgs-review` command and it all seems good. I think everything is good now, let me know if there's any other suggestions!

```
 446 │
 447 │ test result: ok. 243 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.32s
 448 │
 449 │      Running unittests src/bin/rift-cli.rs (target/aarch64-apple-darwin/release/deps/rift_cli-c3a9a24f4b006186)
 450 │
 451 │ running 0 tests
 452 │
 453 │ test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
 454 │
 455 │ Finished cargoCheckHook
 456 │ checkPhase completed in 1 minutes 14 seconds
 457 │ Running phase: installPhase
 458 │ @nix { "action": "setPhase", "phase": "installPhase" }
 459 │ Executing cargoInstallHook
 460 │ Finished cargoInstallHook
 461 │ Running phase: fixupPhase
 462 │ @nix { "action": "setPhase", "phase": "fixupPhase" }
 463 │ checking for references to /nix/var/nix/builds/nix-71810-2370187922/ in /nix/store/gm562czbav195nx33j6b3nrwz3n9sbq9-rift-0.4.3...
 464 │ patching script interpreter paths in /nix/store/gm562czbav195nx33j6b3nrwz3n9sbq9-rift-0.4.3
 465 │ stripping (with command strip and flags -S) in  /nix/store/gm562czbav195nx33j6b3nrwz3n9sbq9-rift-0.4.3/bin
```
