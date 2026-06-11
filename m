From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: properly set pname, version
Date: Thu, 11 Jun 2026 08:18:27 +0000
Message-ID: <528305.c4678577164@nixpkgs.nixlore.dev>
In-Reply-To: <528305@nixpkgs.nixlore.dev>
References: <528305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528305#issuecomment-4678577164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect thinks with this commit `python3Minimal` fails to build on staging.

```
/nix/store/8nkd6s1j3621w9rx95xbhwmzc4msqqwc-python3-minimal-3.13.13/lib/python3.13/config-3.13-x86_64-linux-gnu/__pycache__/python-config.cpython-313.opt-2.pyc
/nix/store/8nkd6s1j3621w9rx95xbhwmzc4msqqwc-python3-minimal-3.13.13/lib/python3.13/config-3.13-x86_64-linux-gnu/__pycache__/python-config.cpython-313.opt-1.pyc
/nix/store/8nkd6s1j3621w9rx95xbhwmzc4msqqwc-python3-minimal-3.13.13/lib/python3.13/config-3.13-x86_64-linux-gnu/Setup.bootstrap
/nix/store/8nkd6s1j3621w9rx95xbhwmzc4msqqwc-python3-minimal-3.13.13/lib/python3.13/config-3.13-x86_64-linux-gnu/Setup.local
find: ‘nuke-refs’: No such file or directory
```
