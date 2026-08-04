From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.18.0 -> 11.20.0
Date: Tue, 04 Aug 2026 21:43:50 +0000
Message-ID: <548223.r4859221507@nixpkgs.nixlore.dev>
In-Reply-To: <548223@nixpkgs.nixlore.dev>
References: <548223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548223#pullrequestreview-4859221507
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is not related to this PR, I noticed there is one test that has a mismatching hash:
```
error: hash mismatch in fixed-output derivation '/nix/store/2pds3my6biza9d4fgq7d0r2bcj45zib1-pnpm-fixup-state-db-test-salted-3kssmcv77g8g.drv':
         specified: sha256-P3PDQAziwUxl2pfYV+QyPVwNpq90Jg46bawTvrT0NOQ=
            got:    sha256-BgIrbZRsJQJP8pEpCUsz7193zYW5eje0kE5jMgaSbw8=
```
Perhaps should be fixed too?

Haven't done enough research to know if it's relevant or not tho.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548223 --package pnpm_11.tests --package pnpm_11`
Commit: `bd9ddce1da93f10873b943b8ad021df702d534bf`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pnpm_11.tests.pnpm.pnpm-fixup-state-db

  :white_check_mark: 8 packages built:

- pnpm_11
- pnpm_11.tests.pnpm.opencloud.idp-web
- pnpm_11.tests.pnpm.opencloud.web
- pnpm_11.tests.pnpm.pnpm-empty-lockfile
- pnpm_11.tests.pnpm.pnpm-workspaces.legacy
- pnpm_11.tests.pnpm.pnpm-workspaces.structured
- pnpm_11.tests.pnpm.pnpm_11_v4
- pnpm_11.tests.version

---

pnpm_11.tests.pnpm.pnpm-fixup-state-db
<pre>Mapping sha512-qYVnV5OEm2AW8cJMCpdV20CDyaN3g0AjDlOGf1OW4iaDEx8MwdtChUp4zu4H0VP3nDRF/8RKWH+IPp9uW0YGZg==	undici-types@7.19.2...
Mapping sha512-sokuT28dxf9JT5Kady1fsXOvI4HVpjZa95NKT5y9PNTIrs2AsobR4GFAA90ZG8M+nxVRLysCXsVj6eGC7Vbrlw==	@types/node@25.6.2...
Mapping sha512-y2TvuxSZPDyQakkFRPZHKFm+KKVqIisdg9/CZwm9ftvKXLP8NRWj38/ODjNbr43SsoXqNuAisEf1GdCxqWcdBw==	typescript@6.0.3...</pre>
