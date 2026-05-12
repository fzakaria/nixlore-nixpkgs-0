From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 13:02:47 +0000
Message-ID: <515614.r4272479913@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#pullrequestreview-4272479913
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
error: hash mismatch in fixed-output derivation '/nix/store/cqjgrl39vrqwz8p6b4mnn4yxgq9zi1q7-9f2492ca27bb1fda64f2b12edc2da17406208b93.diff.drv':
           likely URL: (unknown)
            specified: sha256-MMiyebZsV9xI/5cQXA9F09dDNjwhkBX2+/1J1S8CR0o=
                  got: sha256-E4wS+P7R3VGrBpD7swWMMi/QPTF+9rzAeEyxhbmdiwk=
        expected path: /nix/store/z0achxck2vr6yaywskjy4ikwcq3cjhgb-9f2492ca27bb1fda64f2b12edc2da17406208b93.diff
             got path: /nix/store/ydb6mm57ck28r1xafpnbpscv4ivxdc0m-9f2492ca27bb1fda64f2b12edc2da17406208b93.diff
error: hash mismatch in fixed-output derivation '/nix/store/4a59drg2pg69lgzznpzyj7fpxmb2qxyk-24b18e7363b336962fe160c1dc05ca57ba95783c.diff.drv':
           likely URL: (unknown)
            specified: sha256-yUoYZi4hLmaqndvnCOq1Bq/QXoX24DOZZD4+TEud55o=
                  got: sha256-g5QKI4HuS8MEQ9ddIQNC0j+28Dh9zLAp5RaZX5SWBHk=
        expected path: /nix/store/7n0z0smkx32vydq03253i9jdk3hvq9v6-24b18e7363b336962fe160c1dc05ca57ba95783c.diff
             got path: /nix/store/w88k5b3yi7ywdb0gp96df4rv320b3jd9-24b18e7363b336962fe160c1dc05ca57ba95783c.diff
error: 2 dependencies of derivation '/nix/store/9ygcvr2x9x959fp81ivpzvhxy3cp3a44-libfyaml-0.9.6.drv' failed to build
```
