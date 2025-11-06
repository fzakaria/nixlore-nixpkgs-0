From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: localstatedir=/var so frr_libstatedir is properly set
Date: Thu, 06 Nov 2025 02:32:32 +0000
Message-ID: <458259.c3494583688@nixpkgs.nixlore.dev>
In-Reply-To: <458259@nixpkgs.nixlore.dev>
References: <458259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458259#issuecomment-3494583688
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another config warning, should we fix this too?

```
frr> checking whether --sysconfdir option is FRR-specific... yes, ends in /frr - removing suffix
frr> configure: WARNING: Please remove /frr suffix from --sysconfdir="/etc/frr" (it should be /etc in 99% of cases)
frr> checking whether --localstatedir option is FRR-specific... no, as expected
frr> configure: WARNING: ^
frr> configure: WARNING: ^ 
frr> configure: WARNING: ^ warnings regarding system path configuration were printed above
frr> configure: WARNING: ^ paths have been adjusted by temporary workarounds
frr> configure: WARNING: ^ please fix your ./configure invocation (remove /frr) so it will work without the workarounds
frr> configure: WARNING: ^                             
frr> configure: WARNING: ^                 
```
