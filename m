From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ytmusicapi: 1.11.0 -> 1.11.1
Date: Wed, 03 Sep 2025 17:32:59 +0000
Message-ID: <439282.c3250154955@nixpkgs.nixlore.dev>
In-Reply-To: <439282@nixpkgs.nixlore.dev>
References: <439282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439282#issuecomment-3250154955
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439282`
Commit: `fc309ef60dc25ac99154ec1c4ebd6abd2a83606a`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- monophony
- monophony.dist

  :white_check_mark: 16 packages built:

- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- python312Packages.ytmusicapi
- python312Packages.ytmusicapi.dist
- python313Packages.ytmusicapi
- python313Packages.ytmusicapi.dist
- spotdl
- spotdl.dist
- ytmdl
- ytmdl.dist

---

Error logs: `aarch64-linux`

monophony
<pre>adding &#x27;monophony/frontend/windows/import_window.py&#x27;
adding &#x27;monophony/frontend/windows/main_window.py&#x27;
adding &#x27;monophony/frontend/windows/message_window.py&#x27;
adding &#x27;monophony-3.4.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;monophony-3.4.1.dist-info/METADATA&#x27;
adding &#x27;monophony-3.4.1.dist-info/WHEEL&#x27;
adding &#x27;monophony-3.4.1.dist-info/top_level.txt&#x27;
adding &#x27;monophony-3.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built monophony-3.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/source/dist /build/source/source
Unpacking to: unpacked/monophony-3.4.1...OK
Repacking wheel as ./monophony-3.4.1-py3-none-any.whl...OK
/build/source/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for monophony-3.4.1-py3-none-any.whl
  - ytmusicapi==1.11.0 not satisfied by version 1.11.1</pre>
