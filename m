From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {libkiwix,kiwix-tools}: enable builds on darwin
Date: Mon, 09 Mar 2026 20:09:05 +0000
Message-ID: <498333.c4026575994@nixpkgs.nixlore.dev>
In-Reply-To: <498333@nixpkgs.nixlore.dev>
References: <498333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498333#issuecomment-4026575994
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498333`
Commit: [`ba54fde699e8b47f2ed38fbfb1fa185608fd6cab`](https://github.com/NixOS/nixpkgs/commit/ba54fde699e8b47f2ed38fbfb1fa185608fd6cab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba54fde699e8b47f2ed38fbfb1fa185608fd6cab..pull/498333/head))
Merge: [`41a6d461485c3b761504801cc05aa65ee2db81af`](https://github.com/NixOS/nixpkgs/commit/41a6d461485c3b761504801cc05aa65ee2db81af)

Logs: https://github.com/MysteryBlokHed/nixpkgs-review-gha/actions/runs/22872152641

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kiwix-tools
- libkiwix

---

Error logs: `x86_64-darwin`

libkiwix
<pre>Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.

Summary of Failures:

19/21 libkiwix:server_search       FAIL            0.64s   exit status 1
20/21 libkiwix:library_server      FAIL            1.00s   exit status 1
21/21 libkiwix:server              FAIL            2.53s   exit status 1

Ok:                18
Fail:              3

Full log written to /nix/build/nix-22150-2985978686/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kiwix-tools
- libkiwix

---

Error logs: `aarch64-darwin`

libkiwix
<pre>Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.
Unable to instantiate the HTTP daemon. The port 8001 is maybe already occupied or need more permissions to be open. Please try as root or with a port number higher or equal to 1024.

Summary of Failures:

18/21 libkiwix:library_server      FAIL            0.19s   exit status 1
19/21 libkiwix:server_search       FAIL            0.05s   exit status 1
21/21 libkiwix:server              FAIL            0.96s   exit status 1

Ok:                18
Fail:              3

Full log written to /nix/build/nix-3706-2489984674/source/build/meson-logs/testlog.txt</pre>
