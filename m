From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.19.9 -> 6.19.11
Date: Mon, 09 Mar 2026 01:06:01 +0000
Message-ID: <497953.c4020475535@nixpkgs.nixlore.dev>
In-Reply-To: <497953@nixpkgs.nixlore.dev>
References: <497953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497953#issuecomment-4020475535
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up for testers/maintainers: > While nixpkgs-review has already flagged a failure, please note there are several significant upstream regressions in 6.19.6-zen1. Widespread issues currently reported include:

1.     Complete loss of internal laptop audio.
2.     Wayland compositors (e.g., Hyprland/Sway) crashing on AMD GPUs (VK_ERROR_DEVICE_LOST).
3.     Nvidia DKMS module build failures (specifically against the 590 branch drivers).

Given these directly impact desktop and multimedia use cases, this release might need to be held back or patched.
