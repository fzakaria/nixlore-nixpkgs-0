From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Sat, 21 Nov 2026 01:28:39 +0000
Message-ID: <584256.c7055135875@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-7055135875
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran a full build overnight. This change also runs into the linking error around argument list. I'd hoped that wasn't going to hit 0.13b but it does.   

```
aotriton-0.13b> FAILED: [code=126] v3src/libaotriton_v2.so.0.13.0
aotriton-0.13b> : && /nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/g++ -fPIC -w -g1 -gz -Wno-c++11-narrowing -finput-charset=UTF-8 -O2 -g -DNDEBUG  -shared -Wl,--dependency-file=v3src/CMakeFiles/aotriton_v2.dir/link.d -Wl,-soname,libaotriton_v2.so.0.13.0 -o v3src/libaotriton_v2.so.0.13.0 @CMakeFiles/aotriton_v2.rsp && :
aotriton-0.13b> /nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/g++: line 283: /nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0/bin/g++: Argument list too long
```
