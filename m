From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-ffmpeg: fix build on Darwin; stremio-service: fix build on Darwin
Date: Sun, 08 Nov 2026 10:52:42 +0000
Message-ID: <584563.c6720579945@nixpkgs.nixlore.dev>
In-Reply-To: <584563@nixpkgs.nixlore.dev>
References: <584563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584563#issuecomment-6720579945
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584563`
Commit: [`f4565842964a7a12b593f0ece0e11c84592b05ce`](https://github.com/NixOS/nixpkgs/commit/f4565842964a7a12b593f0ece0e11c84592b05ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4565842964a7a12b593f0ece0e11c84592b05ce..pull/584563/head))
Merge: [`44e593ee4c01f226ecb548069de6c2ce192f0616`](https://github.com/NixOS/nixpkgs/commit/44e593ee4c01f226ecb548069de6c2ce192f0616)

Logs: https://github.com/Mistyttm/nixpkgs-review-gha/actions/runs/42455147878/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- tdarr-node
- tdarr-server

  :white_check_mark: 5 packages built:

- jellyfin-ffmpeg
- stremio-service
- jellyfin
- tdarr
- immich

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- tdarr-node
- tdarr-server

  :white_check_mark: 5 packages built:

- jellyfin-ffmpeg
- jellyfin
- stremio-service
- tdarr
- immich

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- tdarr-node
- tdarr-server

  :x: 2 packages failed to build:

- jellyfin
- stremio-service

  :white_check_mark: 2 packages built:

- jellyfin-ffmpeg
- tdarr
