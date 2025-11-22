From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 04:33:12 +0000
Message-ID: <463804.c3565593099@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3565593099
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine, although one of the `chk_cas` tests is crashing:
```
2>> A:=companion((x^3-2)^2,x) ;
[[0,0,0,0,0,-4],[1,0,0,0,0,0],[0,1,0,0,0,0],[0,0,1,0,0,4],[0,0,0,1,0,0],[0,0,0,0,1,0]]
// dclock1 2.09047
// Time 0
3>> jordan(A);
Root of x^3-2
Trace/BPT trap: 5          /nix/var/nix/builds/nix-build-giac-2.0.0-18.drv-62080-4023707351/giac-2.0.0/src/icas
```
(Note that I am not using the updated version of Giac mentioned above, although that seems to be an entirely different issue.)
