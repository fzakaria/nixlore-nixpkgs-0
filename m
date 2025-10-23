From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 11.0.0 -> 13.0.0
Date: Thu, 23 Oct 2025 08:03:15 +0000
Message-ID: <454590.c3435636996@nixpkgs.nixlore.dev>
In-Reply-To: <454590@nixpkgs.nixlore.dev>
References: <454590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454590#issuecomment-3435636996
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454590`
Commit: `b9cf7b70af625d000b95d9aa0fce4678bca545e3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- copyq

---

Error logs: `x86_64-linux`

copyq
<pre>    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
