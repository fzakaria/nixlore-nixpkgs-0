From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: 4.1.1 -> 4.1.2
Date: Thu, 11 Jun 2026 10:06:51 +0000
Message-ID: <530674.c4679434049@nixpkgs.nixlore.dev>
In-Reply-To: <530674@nixpkgs.nixlore.dev>
References: <530674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530674#issuecomment-4679434049
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530674`
Commit: `da363d534f041ea5d72094cdf60772419c61c0cb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- transmission_4-mac

  :white_check_mark: 6 packages built:

- fragments
- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt5
- transmission_4-qt6

---

transmission_4-mac
<pre>-- Looking for posix_fallocate - found
-- Looking for pread
-- Looking for pread - found
-- Looking for pwrite
-- Looking for pwrite - found
-- Looking for sendfile64
-- Looking for sendfile64 - found
-- Looking for statvfs
-- Looking for statvfs - found
-- Looking for sys/signalfd.h
-- Looking for sys/signalfd.h - found
-- Looking for daemon
-- Looking for daemon - found
-- Looking for syslog
-- Looking for syslog - found
CMake Error at macosx/CMakeLists.txt:7 (find_program):
  Could not find CODESIGN_EXECUTABLE using the following names: codesign

-- Configuring incomplete, errors occurred!</pre>
