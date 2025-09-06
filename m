From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sat, 06 Sep 2025 14:19:42 +0000
Message-ID: <439075.c3262264515@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3262264515
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #0  0x00007ff7272148ce _ZN6vortex13CVrController27CreateBooleanInputComponentEN2vr11EVRButtonIdEbRKSs (driver_lighthouse.so + 0x2148ce)
                                           
I also had this error and Sapphire in the Linux VR Adventures discord told me:

> you need to either update monado (use the one from nixpkgs-xr) or grab an older version of steamvr

I added https://github.com/nix-community/nixpkgs-xr and this crash was gone.

But that's unrelated to this github issue.
