From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 16:49:28 +0000
Message-ID: <583203.c6636505555@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6636505555
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 14\. > 11. dont have time to do myself now but if you revert that commit does it work? should be possible by using `boot.kernelPatches` along with a revert patch of `2f204fe718f5bf519013cc2536ad7bb2cbb51661`
>          
>          
>          Setting `sysctl crypto.af_alg_restrict=0` at runtime alleviated my issue. To make it persist, there is the `boot.kernel.sysctl.*` option of NixOS.

this unfortunately doesnt seem to resolve the issue for me - seems to be additional things at play in my scenario. :/
