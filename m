From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] equibop: 2.1.7 -> 3.1.7
Date: Sat, 22 Nov 2025 18:24:44 +0000
Message-ID: <456790.c3566947248@nixpkgs.nixlore.dev>
In-Reply-To: <456790@nixpkgs.nixlore.dev>
References: <456790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456790#issuecomment-3566947248
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've locally rebased on top of the lastest nixos-unstable commit and this resulted in a new hash for the FOD :/
I'll be taking a closer look at what's changed and how I can avoid this

UPDATE 1:  how, why.
```
Files /nix/store/7zqfkay4ckcwivxrg56b6dn2d0d2sai0-equibop-modules-3.1.0/.bin/esbuild and /nix/store/h177lq68qzrdqi2c4219prvq1lqjiyx3-equibop-modules-3.1.0/.bin/esbuild differ
```

back to draft we go. Force pushed to 3.1.3 + rebased to latest nixos-unstable rev.
