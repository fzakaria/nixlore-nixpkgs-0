From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ustream-{ssl,ssl-mbedtls}: migrate to by-name, move custom args to package file, use strictDeps and structuredAttrs
Date: Fri, 10 Jul 2026 00:59:22 +0000
Message-ID: <540149.c4930982024@nixpkgs.nixlore.dev>
In-Reply-To: <540149@nixpkgs.nixlore.dev>
References: <540149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540149#issuecomment-4930982024
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540149`
Commit: [`e704765aa52f2785781062edf0b418008ef2ac62`](https://github.com/NixOS/nixpkgs/commit/e704765aa52f2785781062edf0b418008ef2ac62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e704765aa52f2785781062edf0b418008ef2ac62..pull/540149/head))
Merge: [`53dfd31cf264f4af405ede1e159a315202a82869`](https://github.com/NixOS/nixpkgs/commit/53dfd31cf264f4af405ede1e159a315202a82869)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/29061157422/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- libubox
- libubox-mbedtls
- netifd
- odhcp6c
- ubus
- uci
- uclient
- udebug
- uhttpd
- uqmi
- ustream-ssl
- ustream-ssl-mbedtls

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- libubox
- libubox-mbedtls
- netifd
- odhcp6c
- ubus
- uci
- uclient
- udebug
- uhttpd
- uqmi
- ustream-ssl
- ustream-ssl-mbedtls

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- uclient
- udebug

  :white_check_mark: 8 packages built:

- libubox
- libubox-mbedtls
- ubus
- uci
- uhttpd
- uqmi
- ustream-ssl
- ustream-ssl-mbedtls
