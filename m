From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxicloud: init at 0.5.5
Date: Sat, 18 Apr 2026 21:57:21 +0000
Message-ID: <511236.c4274636045@nixpkgs.nixlore.dev>
In-Reply-To: <511236@nixpkgs.nixlore.dev>
References: <511236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511236#issuecomment-4274636045
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511236`
Commit: [`5c1028dfa2740a87787cdc22253f30cab88be570`](https://github.com/NixOS/nixpkgs/commit/5c1028dfa2740a87787cdc22253f30cab88be570) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c1028dfa2740a87787cdc22253f30cab88be570..pull/511236/head))
Merge: [`4e235fc88495826178dacb5619bd7400eef90da6`](https://github.com/NixOS/nixpkgs/commit/4e235fc88495826178dacb5619bd7400eef90da6)

Logs: https://github.com/flashonfire/nixpkgs-review-gha/actions/runs/24614168578

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oxicloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oxicloud

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oxicloud

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- oxicloud

---

Error logs: `aarch64-darwin`

oxicloud
<pre>warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: ring@0.17.14: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
error: could not compile `ring` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
