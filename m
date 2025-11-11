From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-compressor: 4.5.1 -> 4.6
Date: Tue, 11 Nov 2025 07:21:28 +0000
Message-ID: <460400.c3515314184@nixpkgs.nixlore.dev>
In-Reply-To: <460400@nixpkgs.nixlore.dev>
References: <460400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460400#issuecomment-3515314184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460400`
Commit: `3764075d2cb8ffd7963663f41582ec0f304b3757`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pretix
- pretix.dist

  :white_check_mark: 19 packages built:

- healthchecks
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django-compressor
- python312Packages.django-compressor.dist
- python312Packages.django-libsass
- python312Packages.django-libsass.dist
- python313Packages.django-compressor
- python313Packages.django-compressor.dist
- python313Packages.django-libsass
- python313Packages.django-libsass.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

pretix
<pre>adding &#x27;pretix/testutils/settings.py&#x27;
adding &#x27;pretix-2025.9.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2025.9.0.dist-info/METADATA&#x27;
adding &#x27;pretix-2025.9.0.dist-info/WHEEL&#x27;
adding &#x27;pretix-2025.9.0.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2025.9.0.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2025.9.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2025.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2025.9.0...OK
Repacking wheel as ./pretix-2025.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 5 minutes 12 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2025.9.0-py3-none-any.whl
  - django-compressor==4.5.1 not satisfied by version 4.6.0</pre>
