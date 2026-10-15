From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Thu, 15 Oct 2026 19:24:06 +0000
Message-ID: <573890.c6200446724@nixpkgs.nixlore.dev>
In-Reply-To: <573890@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#issuecomment-6200446724
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do like the idea of renaming it to "accelerator" since that can apply to things like Tenstorrent's or Ainekk0's hardware.

Do you think we should make a nested hierarchy or a flat hierarchy for this?
Ex. `hostPlatform.accelerator.hasCuda` vs `hostPlatform.accelerator.gpu.hasCuda` and `hostPlatform.accelerator.npu.hasXYZ`.

> toolchains are good to package but FPGA flows themselves shouldn't be in Nixpkgs.

I think both `targetPlatform` and `hostPlatform` use the same configuration, so it might still make sense to encode that information here.
