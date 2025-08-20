From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Wed, 20 Aug 2025 11:20:36 +0000
Message-ID: <433242.r3136110436@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#pullrequestreview-3136110436
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, everything is working as intended. All options, cover art downloader, etc.

The only 'issue' I have is it is loading the wrong KDE style/Breeze theme in the file picker. To see it quickly, click System -> Start File.

This package:
https://github.com/user-attachments/assets/342c7191-e4ce-44e9-bd0b-628f798d4f22

Flatpak:
https://github.com/user-attachments/assets/79997479-9154-4ed0-85f6-79ee7ef45c40

Probably something with my settings, but just wanted to point it out.

## `nixpkgs-review` result for [#433242](https://github.com/NixOS/nixpkgs/pull/433242)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433242`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/17046393147

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- duckstation-unofficial
- gpupad
- spirv-cross
- taisei

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- duckstation-unofficial
- gpupad
- spirv-cross
- taisei

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duckstation-unofficial

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duckstation-unofficial
