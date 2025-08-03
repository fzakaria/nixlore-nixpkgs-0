From: "redchess64" <redchess64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Sun, 03 Aug 2025 21:02:09 +0000
Message-ID: <429624.c3148696289@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3148696289
X-GitHub-Login: redchess64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i looked through some other driver versions because you pointed out other failures and here are the results i found:

fails:
linuxKernel.packages.linux_6_15.nvidia_x11_beta
linuxKernel.packages.linux_6_15.nvidia_x11_beta_open
linuxKernel.packages.linux_6_16.nvidia_x11_beta
linuxKernel.packages.linux_6_16.nvidia_x11_beta_open
linuxKernel.packages.linux_6_16.nvidia_x11_latest_open

succeeds:
linuxKernel.packages.linux_6_15.nvidia_x11_latest
linuxKernel.packages.linux_6_15.nvidia_x11_latest_open
linuxKernel.packages.linux_6_16.nvidia_x11_latest    (note that this is *not* the recommended driver by nvidia)
