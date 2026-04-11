From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.34.0 -> 0.44.0
Date: Sat, 11 Apr 2026 15:10:05 +0000
Message-ID: <508985.c4229644904@nixpkgs.nixlore.dev>
In-Reply-To: <508985@nixpkgs.nixlore.dev>
References: <508985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508985#issuecomment-4229644904
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508985`
Commit: [`7ce2f6105f78710630cfef8929c273b9cfc0daef`](https://github.com/NixOS/nixpkgs/commit/7ce2f6105f78710630cfef8929c273b9cfc0daef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ce2f6105f78710630cfef8929c273b9cfc0daef..pull/508985/head))
Merge: [`7704c1418289425b938c5d489407ced350aebbcd`](https://github.com/NixOS/nixpkgs/commit/7704c1418289425b938c5d489407ced350aebbcd)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/24285021718

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gotools
- jobber
- mgmt
- mtail

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gotools
- jobber
- mgmt
- mtail

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mgmt

  :white_check_mark: 3 packages built:

- gotools
- jobber
- mtail

---

Error logs: `x86_64-darwin`

mgmt
<pre>Generating: parser...
Generating: interpolation...
Generating: wasm...
Generating: funcs...
Building subPackage ./.
# github.com/google/nftables/xt
vendor/github.com/google/nftables/xt/info.go:51:18: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:56:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:62:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/info.go:72:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:77:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:83:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:36:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:38:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:52:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:54:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:54:12: too many errors
# github.com/purpleidea/mgmt/util/password
util/password/password.go:58:27: undefined: unix.TCGETS
util/password/password.go:59:27: undefined: unix.TCSETS</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mgmt

  :white_check_mark: 3 packages built:

- gotools
- jobber
- mtail

---

Error logs: `aarch64-darwin`

mgmt
<pre>Generating: parser...
Generating: interpolation...
Generating: wasm...
Generating: funcs...
Building subPackage ./.
# github.com/google/nftables/xt
vendor/github.com/google/nftables/xt/info.go:51:18: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:56:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:62:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/info.go:72:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:77:13: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/info.go:83:13: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:36:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:38:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:52:12: undefined: unix.NFPROTO_IPV4
vendor/github.com/google/nftables/xt/util.go:54:12: undefined: unix.NFPROTO_IPV6
vendor/github.com/google/nftables/xt/util.go:54:12: too many errors
# github.com/purpleidea/mgmt/util/password
util/password/password.go:58:27: undefined: unix.TCGETS
util/password/password.go:59:27: undefined: unix.TCSETS</pre>
