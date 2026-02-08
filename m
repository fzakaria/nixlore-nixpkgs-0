From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro: 0.8.206 -> 0.9.2
Date: Sun, 08 Feb 2026 01:08:44 +0000
Message-ID: <487587.r3768608624@nixpkgs.nixlore.dev>
In-Reply-To: <487587@nixpkgs.nixlore.dev>
References: <487587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487587#pullrequestreview-3768608624
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Darwin failure is pre-existing:

```
NIXPKGS_ALLOW_UNFREE=1 nom-build -A kiro
these 2 derivations will be built:
  /nix/store/qjprldrr4547xar8lj6y8chqdvsl2a2d-kiro-ide-0.8.206-stable-darwin-arm64.dmg.drv
  /nix/store/3ijkbdcdh0xqb0g7fjqhmq57a966vl8f-kiro-0.8.206.drv
kiro-ide-0.8.206-stable-darwin-arm64.dmg> building '/nix/store/qjprldrr4547xar8lj6y8chqdvsl2a2d-kiro-ide-0.8.206-stable-darwin-arm64.dmg.drv'
kiro-ide-0.8.206-stable-darwin-arm64.dmg> structuredAttrs is enabled
kiro-ide-0.8.206-stable-darwin-arm64.dmg>
kiro-ide-0.8.206-stable-darwin-arm64.dmg> trying https://prod.download.desktop.kiro.dev/releases/stable/darwin-arm64/signed/0.8.206/kiro-ide-0.8.206-stable-darwin-arm64.dmg
kiro-ide-0.8.206-stable-darwin-arm64.dmg>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
kiro-ide-0.8.206-stable-darwin-arm64.dmg>                                  Dload  Upload   Total   Spent    Left  Speed
kiro-ide-0.8.206-stable-darwin-arm64.dmg> 100 267.1M 100 267.1M   0     0 23529k     0   0:00:11  0:00:11 --:--:-- 27435k
kiro> building '/nix/store/3ijkbdcdh0xqb0g7fjqhmq57a966vl8f-kiro-0.8.206.drv'
kiro> Running phase: unpackPhase
kiro> unpacking source archive /nix/store/w53r5mrc0dcqgpk14q0gmny0v57vznv3-kiro-ide-0.8.206-stable-darwin-arm64.dmg
kiro> do not know how to unpack source archive /nix/store/w53r5mrc0dcqgpk14q0gmny0v57vznv3-kiro-ide-0.8.206-stable-darwin-arm64.dmg
error: Cannot build '/nix/store/3ijkbdcdh0xqb0g7fjqhmq57a966vl8f-kiro-0.8.206.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/07blnd6fnmwq3g3ymkxcdbjp3wchn467-kiro-0.8.206
       Last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/w53r5mrc0dcqgpk14q0gmny0v57vznv3-kiro-ide-0.8.206-stable-darwin-arm64.dmg
       > do not know how to unpack source archive /nix/store/w53r5mrc0dcqgpk14q0gmny0v57vznv3-kiro-ide-0.8.206-stable-darwin-arm64.dmg
       For full logs, run:
         nix log /nix/store/3ijkbdcdh0xqb0g7fjqhmq57a966vl8f-kiro-0.8.206.drv
```

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
