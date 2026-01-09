From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iperf3: error:1C80006A:Provider routines::output buffer too small (aarch64)
Date: Fri, 09 Jan 2026 16:40:31 +0000
Message-ID: <458094.c3729737993@nixpkgs.nixlore.dev>
In-Reply-To: <458094@nixpkgs.nixlore.dev>
References: <458094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458094#issuecomment-3729737993
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My setup looks like this:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260102.64049ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/llpp2pmwcm81h1j45bw4mz9ifxgfxmzj-source`

I have the same issue with the 25.11 version of iperf3 (3.19.1). 
Once I updated to the unstable version (3.20), it was fixed. 
I assume it's to do with the OpenSSL version that 3.19.1 was built with: https://github.com/esnet/iperf/pull/1956
