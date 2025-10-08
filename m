From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: fix cmake 4 compatibility
Date: Wed, 08 Oct 2025 03:00:43 +0000
Message-ID: <449741.c3379390760@nixpkgs.nixlore.dev>
In-Reply-To: <449741@nixpkgs.nixlore.dev>
References: <449741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449741#issuecomment-3379390760
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449741 --package ois`
Commit: `fcca79ae4e10cd9d30b80221b3da8491110777d2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ois

---

Error logs: `x86_64-linux`

ois
<pre>-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Configuring done (3.1s)
CMake Error at CMakeLists.txt:191 (add_dependencies):
  The dependency target &quot;X11&quot; of target &quot;OIS&quot; does not exist.

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
