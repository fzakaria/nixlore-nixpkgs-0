From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 04 May 2026 20:15:56 +0000
Message-ID: <471091.c4374173702@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4374173702
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't actually mind, personally, having a linux_latest-rt in Nixpkgs

Oh, I had totally neglected that this would imply the whole matrix of LTS releases. Personally, I would be totally happy with only having PREEMPT_RT for latest. I think this would match the intention well of covering development, quick testing, audio workstation and personal uses cases for most people without wasting builds on configs that may not even end up being bespoke enough for commercial users.
