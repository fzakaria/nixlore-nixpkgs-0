From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 31 Aug 2026 09:01:52 +0000
Message-ID: <558246.c5476130170@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5476130170
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a config commit. It enables `AMD_PMF_UTIL_SUPPORT`, `NTFS_FS_WOF_COMPRESSION`, `BINFMT_MISC_BPF`, and `DINGHAI`, which lets autoModules build `DINGHAI_PF`. The config builds with the intended values. Couldn't see cause so I didn't touch `PCIE_CADENCE_DEBUGFS`. Left `IMA_INIT_LATE_SYNC` for the people you pinged.

Bit out of my depth, Claude assisted my research. Edit or replace the commit however you see fit.
