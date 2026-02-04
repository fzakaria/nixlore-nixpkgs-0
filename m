From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit-zfs: use Python from cockpit, drop firewalld dependency
Date: Wed, 04 Feb 2026 08:56:56 +0000
Message-ID: <486802.c3846164967@nixpkgs.nixlore.dev>
In-Reply-To: <486802@nixpkgs.nixlore.dev>
References: <486802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486802#issuecomment-3846164967
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486802`
Commit: [`c91d4677741f2914be1340d2f64b3663359f7cb6`](https://github.com/NixOS/nixpkgs/commit/c91d4677741f2914be1340d2f64b3663359f7cb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c91d4677741f2914be1340d2f64b3663359f7cb6..pull/486802/head))
Merge: [`0186e91e3f65a453b7cf6d23a42922b7118eb7a8`](https://github.com/NixOS/nixpkgs/commit/0186e91e3f65a453b7cf6d23a42922b7118eb7a8)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/21664177577

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cockpit

  :white_check_mark: 1 package built:

- cockpit-zfs

---

Error logs: `x86_64-linux`

cockpit
<pre>checking whether to install to prefix only... yes
checking whether to build selinux policy, and which... no
checking for library containing argp_parse... none required
checking for library containing fts_close... none required
checking pkg-config is at least version 0.9.0... yes
checking for gio-2.0 &gt;= 2.56 gio-unix-2.0... yes
checking for libsystemd &gt;= 235... yes
checking for json-glib-1.0 &gt;= 1.4... yes
checking for gnutls &gt;= 3.6.0... yes
checking for krb5-gssapi &gt;= 1.11 krb5 &gt;= 1.11... yes
checking for security/pam_appl.h... yes
checking for crypt.h... yes
checking for crypt_r in -lcrypt... yes
checking for xgettext... /nix/store/ykz6g9bnl3kka132wiw355rzk0bibdqn-gettext-0.25.1/bin/xgettext
checking for ssh-add... /usr/bin/ssh-add
checking for ssh-agent... /usr/bin/ssh-agent
checking for asan flags... no
checking whether to build documentation... yes
checking for xsltproc... no
configure: error: the xsltproc command was not found (perhaps --disable-doc)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cockpit

  :white_check_mark: 1 package built:

- cockpit-zfs

---

Error logs: `aarch64-linux`

cockpit
<pre>checking whether to install to prefix only... yes
checking whether to build selinux policy, and which... no
checking for library containing argp_parse... none required
checking for library containing fts_close... none required
checking pkg-config is at least version 0.9.0... yes
checking for gio-2.0 &gt;= 2.56 gio-unix-2.0... yes
checking for libsystemd &gt;= 235... yes
checking for json-glib-1.0 &gt;= 1.4... yes
checking for gnutls &gt;= 3.6.0... yes
checking for krb5-gssapi &gt;= 1.11 krb5 &gt;= 1.11... yes
checking for security/pam_appl.h... yes
checking for crypt.h... yes
checking for crypt_r in -lcrypt... yes
checking for xgettext... /nix/store/a6sdsa1n6l44fb1nghajd7nyhr1q0h1l-gettext-0.25.1/bin/xgettext
checking for ssh-add... /usr/bin/ssh-add
checking for ssh-agent... /usr/bin/ssh-agent
checking for asan flags... no
checking whether to build documentation... yes
checking for xsltproc... no
configure: error: the xsltproc command was not found (perhaps --disable-doc)</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
