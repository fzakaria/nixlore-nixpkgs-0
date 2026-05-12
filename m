From: "koalalorenzo" <koalalorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] schedctl: init at 1.2.1
Date: Tue, 12 May 2026 09:11:04 +0000
Message-ID: <518782.c4429002258@nixpkgs.nixlore.dev>
In-Reply-To: <518782@nixpkgs.nixlore.dev>
References: <518782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518782#issuecomment-4429002258
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518782`
Commit: `dbe6a06f97b0158823aebdb6143e62c568443c34`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- schedctl

---

Error logs: `aarch64-darwin`

schedctl
<pre>go: downloading github.com/tchap/go-patricia/v2 v2.3.3
go: downloading github.com/miekg/pkcs11 v1.1.1
go: downloading github.com/stefanberger/go-pkcs11uri v0.0.0-20230803200340-78284954bff6
go: downloading github.com/acarl005/stripansi v0.0.0-20180116102854-5a71ef0e047d
go: downloading github.com/mattn/go-runewidth v0.0.16
go: downloading github.com/VividCortex/ewma v1.2.0
go: downloading golang.org/x/time v0.14.0
go: downloading github.com/smallstep/pkcs7 v0.1.1
go: downloading github.com/chzyer/readline v1.5.1
go: downloading github.com/mattn/go-sqlite3 v1.14.32
go: downloading github.com/gorilla/mux v1.8.1
go: downloading github.com/golang/protobuf v1.5.4
go: downloading github.com/rivo/uniseg v0.4.7
go: downloading github.com/spf13/cobra v1.10.2
# github.com/proglottis/gpgme
# [pkg-config --cflags  -- gpgme]
Package gpgme was not found in the pkg-config search path.
Perhaps you should add the directory containing `gpgme.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;gpgme&#x27; found</pre>
