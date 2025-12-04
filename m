From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmpp: 1.11.3 -> 1.12.0
Date: Thu, 04 Dec 2025 09:33:26 +0000
Message-ID: <460354.c3611100254@nixpkgs.nixlore.dev>
In-Reply-To: <460354@nixpkgs.nixlore.dev>
References: <460354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460354#issuecomment-3611100254
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460354`
Commit: [`7d9fa6672e577920a661a7aa57c62713382431d9`](https://github.com/NixOS/nixpkgs/commit/7d9fa6672e577920a661a7aa57c62713382431d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d9fa6672e577920a661a7aa57c62713382431d9..pull/460354/head))
Merge: [`843eead7d703b0e8b5a67f22577aafb3a8e58484`](https://github.com/NixOS/nixpkgs/commit/843eead7d703b0e8b5a67f22577aafb3a8e58484)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19923958722

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kaidan

  :white_check_mark: 1 package built:

- qxmpp

---

Error logs: `x86_64-linux`

kaidan
<pre>  Target &quot;kaidan&quot; links to:

    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kaidan

  :white_check_mark: 1 package built:

- qxmpp

---

Error logs: `aarch64-linux`

kaidan
<pre>  Target &quot;kaidan&quot; links to:

    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
