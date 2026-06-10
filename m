From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-countries: 8.2.0 -> 9.0.0
Date: Wed, 10 Jun 2026 16:10:56 +0000
Message-ID: <530412.c4672094239@nixpkgs.nixlore.dev>
In-Reply-To: <530412@nixpkgs.nixlore.dev>
References: <530412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530412#issuecomment-4672094239
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530412`
Commit: `f695589336897c7a2ca040e0274a509199a64e0c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pretix
- pretix.dist

  :white_check_mark: 11 packages built:

- authentik
- lasuite-docs
- lasuite-docs.dist
- lasuite-drive
- lasuite-drive.dist
- lasuite-meet
- lasuite-meet.dist
- python313Packages.django-countries
- python313Packages.django-countries.dist
- python314Packages.django-countries
- python314Packages.django-countries.dist

---

Error logs: `x86_64-linux`

pretix
<pre>adding &#x27;pretix/testutils/settings.py&#x27;
adding &#x27;pretix-2026.5.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2026.5.1.dist-info/METADATA&#x27;
adding &#x27;pretix-2026.5.1.dist-info/WHEEL&#x27;
adding &#x27;pretix-2026.5.1.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2026.5.1.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2026.5.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2026.5.1-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/pretix-2026.5.1...OK
Repacking wheel as ./pretix-2026.5.1-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
buildPhase completed in 52 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2026.5.1-py3-none-any.whl
  - django-countries==8.2.* not satisfied by version 9.0.0</pre>
