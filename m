From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Mon, 14 Sep 2026 01:07:37 +0000
Message-ID: <562711.c5657633197@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-5657633197
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

finally got it working!!!!

https://github.com/user-attachments/assets/f89ca8ae-dce0-4c94-9259-7c1d135b5c0b

currently rebased on top of https://github.com/NixOS/nixpkgs/pull/563053, will get that cleaned up when it gets merged

I believe the current release (0.1.2) will work on `x86_64-linux` but not `aarch64-linux` due to the ffmpeg addon - I think after the godot-mono PR gets merged I'll roll this package back to `0.1.2` and reset platforms back to just `x86-64-linux` and generally get this PR into a mergable state

I'll leave the code for `aarch64-linux` support in the package so that updating to `0.2` when that hits requires less work and before that release I'll try to get a `aarch64-linux` preset merged upstream to get rid of the in-tree `export_presets.cfg`
