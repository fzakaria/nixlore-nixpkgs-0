From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 10:02:16 +0000
Message-ID: <445812.c3333212930@nixpkgs.nixlore.dev>
In-Reply-To: <445812@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#issuecomment-3333212930
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Information :** 
Here's some information you should know.
If you're updating this package, be careful.
1. `libsignal-ffi` has a `SECP224R1` dependency, which is currently considered weak.
2. `python3xPackages.primp` has an override of `borringssl`, which affects several Python packages. (Normally, you shouldn't have any problems afterward.)
3. The structure of boringssl may change, so be aware of this as well.
Ex: *.a or bssl path
4. https://github.com/NixOS/nixpkgs/pull/447300
5. If you're updating this package, please pay attention to these points.
