From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 11.0.0 -> 12.0.1
Date: Thu, 23 Oct 2025 09:49:37 +0000
Message-ID: <448915.c3436043197@nixpkgs.nixlore.dev>
In-Reply-To: <448915@nixpkgs.nixlore.dev>
References: <448915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448915#issuecomment-3436043197
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448915`
Commit: `70bfc5becd8f51d46949ec58a2674ccd065cabe6`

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

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
