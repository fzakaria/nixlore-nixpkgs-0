From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olive-editor: fix build
Date: Sun, 02 Nov 2025 18:49:08 +0000
Message-ID: <452190.c3478184649@nixpkgs.nixlore.dev>
In-Reply-To: <452190@nixpkgs.nixlore.dev>
References: <452190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452190#issuecomment-3478184649
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452190`
Commit: `31ea8faebfe030ed96b3d97e5cf3b19e65c6216c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- olive-editor

---

Error logs: `x86_64-linux`

olive-editor
<pre>
  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
