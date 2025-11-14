From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venator: init at 1.0.4
Date: Fri, 14 Nov 2025 12:48:22 +0000
Message-ID: <428403.c3532582983@nixpkgs.nixlore.dev>
In-Reply-To: <428403@nixpkgs.nixlore.dev>
References: <428403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428403#issuecomment-3532582983
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428403 --eval local`
Commit: [`ce98addc92397574196201a7f0bfc88c901e77c8`](https://github.com/NixOS/nixpkgs/commit/ce98addc92397574196201a7f0bfc88c901e77c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce98addc92397574196201a7f0bfc88c901e77c8..pull/428403/head))
Merge: [`59b7a835042ef39dade7fe1f1c7529c8fed0b910`](https://github.com/NixOS/nixpkgs/commit/59b7a835042ef39dade7fe1f1c7529c8fed0b910)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19360483462

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- venator

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-darwin`

venator
<pre>patching script interpreter paths in node_modules
~/source
Finished npmConfigHook
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-22017-2343877856/source/Cargo.lock and /nix/build/nix-22017-2343877856/venator-1.0.4-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
~/source/venator-app/src-tauri ~/source
cargo-tauri.hook cargoFlags: -j 3 --target x86_64-apple-darwin --offline --profile release
cargo-tauri.hook tauriFlags: --bundles app --target x86_64-apple-darwin
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.2.3) : @tauri-apps/api (v2.0.1)
tauri-plugin-fs (v2.2.0) : @tauri-apps/plugin-fs (v2.0.0)
tauri-plugin-clipboard-manager (v2.2.0) : @tauri-apps/plugin-clipboard-manager (v2.0.0)
tauri-plugin-dialog (v2.2.0) : @tauri-apps/plugin-dialog (v2.0.0)</pre>
