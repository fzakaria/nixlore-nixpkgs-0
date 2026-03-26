From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Thu, 26 Mar 2026 22:28:06 +0000
Message-ID: <489883.c4138735087@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4138735087
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been able to test this version successfully. TUN mode, however, doesn't work. It does seem that dns hijack fix would be appropriate. The corresponding commit is https://github.com/throneproj/Throne/commit/0d994bf74572cc4ba4e2e25efd2c7d7d481b3bc6, but I couldn't test it because of the go vendor hash mismatch I can't quite grasp:

Mismatch error
```
error: hash mismatch in fixed-output derivation '/nix/store/acbypv7bxv3jlz6d03qz5d7dk4qcpvzl-throne-core-1.1-hijack-fixed-go-modules.drv':
           likely URL: (unknown)
            specified: sha256-E9CMVZfgHlop2AdjmZx3fWbJIE8NOu5GyUftwN/BXmc=
                  got: sha256-dzpvoqS5Rx7JTU9k1SYexSIrwTeMHVUReu4/aBuokZc=
        expected path: /nix/store/8rw37vlhd059qc2xdngq39zcl3vzi8ry-throne-core-1.1-hijack-fixed-go-modules
             got path: /nix/store/z0wsdikja558mim02ijpd4jmjy504jmp-throne-core-1.1-hijack-fixed-go-modules
```
