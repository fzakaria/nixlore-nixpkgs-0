From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.whitenoise: 6.9.0 -> 6.11.0
Date: Tue, 23 Sep 2025 14:55:58 +0000
Message-ID: <444966.c3324385133@nixpkgs.nixlore.dev>
In-Reply-To: <444966@nixpkgs.nixlore.dev>
References: <444966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444966#issuecomment-3324385133
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444966`
Commit: `99f1fc5756586925cca5d3b60d8c109d9c44ab67`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- searxng
- searxng.dist

  :white_check_mark: 16 packages built:

- glitchtip
- healthchecks
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.whitenoise
- python312Packages.whitenoise.dist
- python313Packages.whitenoise
- python313Packages.whitenoise.dist
- tandoor-recipes

---

Error logs: `x86_64-linux`

searxng
<pre>2025-09-23 14:44:28,596 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/licenses/AUTHORS.rst'
2025-09-23 14:44:28,597 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/licenses/LICENSE'
2025-09-23 14:44:28,597 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/METADATA'
2025-09-23 14:44:28,597 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/WHEEL'
2025-09-23 14:44:28,597 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/entry_points.txt'
2025-09-23 14:44:28,597 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/top_level.txt'
2025-09-23 14:44:28,598 INFO:wheel: adding 'searxng-2025.9.11+7c1ebc01.dist-info/RECORD'
2025-09-23 14:44:28,599 INFO:root: removing build/bdist.linux-x86_64/wheel
Successfully built searxng-2025.9.11+7c1ebc01-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/searxng-2025.9.11+7c1ebc01...OK
Repacking wheel as ./searxng-2025.9.11+7c1ebc01-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for searxng-2025.9.11+7c1ebc01-py3-none-any.whl
  - whitenoise==6.9.0 not satisfied by version 6.11.0</pre>
