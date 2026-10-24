From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 14:54:42 +0000
Message-ID: <577803.c6385668979@nixpkgs.nixlore.dev>
In-Reply-To: <577803@nixpkgs.nixlore.dev>
References: <577803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577803#issuecomment-6385668979
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 577803`
Commit: [`13307d8861cdf3f4db441c3afffeb3080e84b1ef`](https://github.com/NixOS/nixpkgs/commit/13307d8861cdf3f4db441c3afffeb3080e84b1ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13307d8861cdf3f4db441c3afffeb3080e84b1ef..pull/577803/head))
Merge: [`650e25ae55c625323f915529f57606bc0515bf58`](https://github.com/NixOS/nixpkgs/commit/650e25ae55c625323f915529f57606bc0515bf58)

Triggered by @thesn10 (38666407)
Logs: https://github.com/thesn10/nixpkgs-review-gha/actions/runs/40103238551/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- dash-mpd-cli
- tdarr-node
- tdarr-server
- tdarr
:white_check_mark: 3 packages built:

- gpac
- gpac-unstable
- ccextractor

---
### `aarch64-linux`
:x: 4 packages failed to build:

- dash-mpd-cli
- tdarr-server
- tdarr-node
- tdarr
:white_check_mark: 3 packages built:

- gpac
- gpac-unstable
- ccextractor

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- tdarr
- tdarr-node
- tdarr-server
:white_check_mark: 4 packages built:

- ccextractor
- dash-mpd-cli
- gpac
- gpac-unstable
