From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 31 Aug 2026 07:22:01 +0000
Message-ID: <558246.c5475112075@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5475112075
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably update our kconfig as well. At a quick glance, `CONFIG_AMD_PMF_UTIL_SUPPORT`, `CONFIG_BINFMT_MISC_BPF`, `CONFIG_DINGHAI`, `CONFIG_IMA_INIT_LATE_SYNC` (CC @ElvishJerricco @RaitoBezarius for TPM stuff), `CONFIG_NTFS_FS_WOF_COMPRESSION`, `CONFIG_PCIE_CADENCE_DEBUGFS` look interesting.
