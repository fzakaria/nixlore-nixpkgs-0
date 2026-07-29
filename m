From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 16.6.0 -> 16.8.9
Date: Wed, 29 Jul 2026 19:23:48 +0000
Message-ID: <547161.c5122502976@nixpkgs.nixlore.dev>
In-Reply-To: <547161@nixpkgs.nixlore.dev>
References: <547161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547161#issuecomment-5122502976
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547161`
Commit: `24486305643327545ca833fd34e64d4945818ab7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mark

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mark

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mark

---

mark
<pre>Building subPackage ./markdown
Building subPackage ./mermaid
Building subPackage ./metadata
Building subPackage ./page
Building subPackage ./parser
Building subPackage ./renderer
Building subPackage ./stdlib
Building subPackage ./transformer
Building subPackage ./types
Building subPackage ./util
Building subPackage ./vfs
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/var/nix/builds/nix-17801-1461020979/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5ac
FAIL	github.com/kovetskiy/mark/v16	0.446s
FAIL</pre>
