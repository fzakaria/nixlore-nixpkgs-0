From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-countries: 7.6.1 -> 8.0.0
Date: Wed, 05 Nov 2025 14:25:20 +0000
Message-ID: <458832.c3491507839@nixpkgs.nixlore.dev>
In-Reply-To: <458832@nixpkgs.nixlore.dev>
References: <458832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458832#issuecomment-3491507839
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458832`
Commit: `37ceb762f441b38ea84a5b912870934f9241000b`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist

  :white_check_mark: 9 packages built:

- authentik
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- python312Packages.django-countries
- python312Packages.django-countries.dist
- python313Packages.django-countries
- python313Packages.django-countries.dist

---

Error logs: `x86_64-linux`

pretalx
<pre>processing file django.po in /build/source/build/lib/pretalx/locale/el/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ru/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/cs/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ko/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/vi/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ca/LC_MESSAGES

436 static files copied to &#x27;/build/source/src/static.dist&#x27;, 1092 post-processed.
/build/source/dist /build/source
Unpacking to: unpacked/pretalx-2025.1.0...OK
Repacking wheel as ./pretalx-2025.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretalx-2025.1.0-py3-none-any.whl
  - django-countries~=7.0 not satisfied by version 8.0.0</pre>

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
buildPhase completed in 1 minutes 16 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2025.9.0-py3-none-any.whl
  - django-countries==7.6.* not satisfied by version 8.0.0</pre>
