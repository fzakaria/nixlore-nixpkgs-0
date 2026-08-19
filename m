From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 5.13.9 -> 6.0.1
Date: Wed, 19 Aug 2026 10:33:35 +0000
Message-ID: <543541.c5340908461@nixpkgs.nixlore.dev>
In-Reply-To: <543541@nixpkgs.nixlore.dev>
References: <543541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543541#issuecomment-5340908461
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 6.0.1
Diff: https://git.dec05eba.com/gpu-screen-recorder/log/?h=5.15.1&showmsg=1&qt=range&q=5.13.9..6.0.1

[Upstream](https://git.dec05eba.com/gpu-screen-recorder/commit/?id=e9f9cf02071d5cbaaf3c0e59c344e58f506bd6fb) changed `ffmpeg_static` from a Boolean to a combo box (auto, true, false), with the default set to auto. So set it to fasle to prevent Nix from downloading and building FFmpeg.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543541`
Commit: `dc52dcfe2adf55163bdf4cfbe4e7ee91243c653f`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- caelestia-cli
- caelestia-shell
- gpu-screen-recorder
- gpu-screen-recorder-gtk
- gpu-screen-recorder-ui
