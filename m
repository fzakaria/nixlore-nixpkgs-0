From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 15:52:40 +0000
Message-ID: <477789.c3779077672@nixpkgs.nixlore.dev>
In-Reply-To: <477789@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#issuecomment-3779077672
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477789`
Commit: `4610280d36c943e79262e038b2dc388fee1a4ff4`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- openroad

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- librelane
- librelane.dist
- openroad

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- openroad

---

Error logs: `aarch64-darwin`

openroad
<pre>1 warning generated.
1 warning generated.
In file included from /nix/var/nix/builds/nix-88795-4214266846/source/src/pdn/src/via_repair.cpp:4:
In file included from /nix/var/nix/builds/nix-88795-4214266846/source/src/pdn/src/via_repair.h:11:
In file included from /nix/var/nix/builds/nix-88795-4214266846/source/src/odb/include/odb/db.h:29:
In file included from /nix/var/nix/builds/nix-88795-4214266846/source/src/odb/include/odb/dbTypes.h:11:
In file included from /nix/var/nix/builds/nix-88795-4214266846/source/src/odb/include/odb/geom.h:17:
In file included from /nix/var/nix/builds/nix-88795-4214266846/source/src/odb/include/odb/isotropy.h:20:
/nix/var/nix/builds/nix-88795-4214266846/source/src/utl/include/utl/Logger.h:171:5: warning: &#x27;sprintf&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Wdeprecated-declarations]
  171 |     sprintf(tool_id, &quot;%s-%04d&quot;, tool_names_[tool], id);
      |     ^
/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
[ 89%] Built target pdn
make: *** [Makefile:146: all] Error 2</pre>
