From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmylua-check: init at 0.10.0
Date: Tue, 05 Aug 2025 21:41:30 +0000
Message-ID: <431264.c3156735207@nixpkgs.nixlore.dev>
In-Reply-To: <431264@nixpkgs.nixlore.dev>
References: <431264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431264#issuecomment-3156735207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431264`
Commit: `0fa2e12bf1270e5d3760dc69bb5c823b4dbc6be8`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emmylua_check

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emmylua_check

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- emmylua_check

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- emmylua_check

---

Error logs: `x86_64-darwin`

emmylua_check
<pre>   Compiling ident_case v1.0.1
   Compiling arc-swap v1.7.1
   Compiling strsim v0.11.1
   Compiling unsafe-libyaml v0.2.11
   Compiling triomphe v0.1.14
   Compiling serde_yaml v0.9.34+deprecated
   Compiling darling_core v0.20.11
   Compiling itertools v0.11.0
   Compiling toml v0.8.23
   Compiling base62 v2.2.1
   Compiling normpath v1.3.0
   Compiling version_check v0.9.5
   Compiling getrandom v0.3.3
   Compiling lazy_static v1.5.0
   Compiling siphasher v1.0.1
   Compiling hashbrown v0.14.5
   Compiling rustix v1.0.8
   Compiling zerocopy v0.8.26
Read from remote host darwin-build-box.nix-community.org: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
