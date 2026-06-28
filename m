From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 5.8.3 -> 5.8.4
Date: Sun, 28 Jun 2026 02:33:34 +0000
Message-ID: <536067.r4586885063@nixpkgs.nixlore.dev>
In-Reply-To: <536067@nixpkgs.nixlore.dev>
References: <536067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536067#pullrequestreview-4586885063
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  10.rebuild-darwin: 1-10

Please set `meta.platforms = lib.platforms.linux`.

`podman.tests.podman-tls-ghostunnel` fails with
```
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
Checking ------------------------------------------------------------ 1/1 files ^Mwarning[deprecated]: The function `system` is deprecated
   --> testScriptWithTypes:146:10
    |
146 |   r = os.system(command)
    |          ^^^^^^ Soft deprecated. Use the subprocess module instead.
    |

Found 1 diagnostic
```
Would you mind updating that?
