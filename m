From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Fri, 16 Jan 2026 21:00:03 +0000
Message-ID: <469378.c3761794634@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3761794634
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this PR onto my system yesterday and have been running it since. All the normal ROCm tools seem to work (e.g. rocminfo, rocm-smi, rocblas-bench, hipcc, etc,) and I've tried some applications which use ROCm, so it looks good to me.

I'm a bit concerned that the next bump will be tricky, it looks like ROCm has changed build infrastructure to something called "TheRock" so it might need some big changes :disappointed:
