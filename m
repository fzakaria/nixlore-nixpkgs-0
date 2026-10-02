From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Fri, 02 Oct 2026 08:03:36 +0000
Message-ID: <569341.c5947851894@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#issuecomment-5947851894
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569341`
Commit: `6665b0d383bdd363d0e3f2009c20d129a0501e52`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- openvpn3

  ✅ 1 package built:

- gdbuspp

---

openvpn3
<pre>[50/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_session_session-auth.cpp.o
[51/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_session_session-acl.cpp.o
[52/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_journal.cpp.o
[53/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_log_event-logger.cpp.o
[54/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_session_session-stats.cpp.o
[55/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_session_session-manage.cpp.o
[56/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_log_log-attach.cpp.o
[57/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_log_log.cpp.o
[58/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_config_configs-list.cpp.o
[59/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_config_config-acl.cpp.o
[60/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_config_config-remove.cpp.o
[61/161] Compiling C++ object libnetcfgmgr.a.p/src_netcfg_dns_proxy-systemd-resolved.cpp.o
[62/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/arghelpers.cpp.o
[63/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_config_config-dump.cpp.o
[64/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_init-config.cpp.o
[65/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_session_sessions-list.cpp.o
[66/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_config_config-manage.cpp.o
[67/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_config_config-import.cpp.o
[68/161] Compiling C++ object src/ovpn3cli/libcommandscollection.a.p/commands_session_session-start.cpp.o
ninja: build stopped: subcommand failed.</pre>
