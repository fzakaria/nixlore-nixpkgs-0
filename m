From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x86info: drop
Date: Wed, 03 Sep 2025 11:15:58 +0000
Message-ID: <438089.c3248808289@nixpkgs.nixlore.dev>
In-Reply-To: <438089@nixpkgs.nixlore.dev>
References: <438089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438089#issuecomment-3248808289
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work for me:
> 
> ```
> % /nix/store/shlxw24p2iqpz7pw5ihyv9ixy3avxn2x-x86info-0-unstable-2021-08-07/bin/x86info
> x86info 2025-07-26
> Found 32 identical CPUs
> Extended Family: 8 Extended Model: 7 Family: 15 Model: 113 Stepping: 0
> CPU Model (x86info's best guess): Unknown CPU 0x870f10
> Processor name string (BIOS programmed): AMD Ryzen 9 3950X 16-Core Processor
> 
> Monitor/Mwait: min/max line size 64/64, ecx bit 0 support, enumeration extension
> SVM: revision 1, 32768 ASIDs, np, lbrVirt, SVMLock, NRIPSave, TscRateMsr, VmcbClean, FlushByAsid, DecodeAssists, PauseFilter, PauseFilterThreshold
> Address Size: 48 bits virtual, 48 bits physical
> The physical package has 32 of 128 possible cores implemented.
>  running at an estimated 3.50GHz
> ```
> 
> Is it useful? I don't know, but it seems to work.

My i7-4790K was identified as a Xeon E3. I guess `Unknown CPU` does work better here...
