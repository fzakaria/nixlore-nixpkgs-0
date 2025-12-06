From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyrtranslit: 1.1.1 -> 1.2.0
Date: Sat, 06 Dec 2025 23:01:07 +0000
Message-ID: <463719.c3621336139@nixpkgs.nixlore.dev>
In-Reply-To: <463719@nixpkgs.nixlore.dev>
References: <463719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463719#issuecomment-3621336139
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463719`
Commit: `6ec3361d56ee47be5cc50ef314485a88ca6a2418`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 4 packages built:

- python312Packages.cyrtranslit
- python312Packages.cyrtranslit.dist
- python313Packages.cyrtranslit
- python313Packages.cyrtranslit.dist

---

Error logs: `x86_64-linux`

weblate
<pre>File “/build/source/weblate/locale/km/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/km/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

478 static files copied to &#x27;/nix/store/nxggnxj3bp5lbb2ymabr6ms34xl6bbcl-weblate-5.14.3-static&#x27;.
Compressing... done
Compressed 21 block(s) from 1644 template(s) for 12 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.14.3...OK
Repacking wheel as ./weblate-5.14.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 52 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.14.3-py3-none-any.whl
  - cyrtranslit&lt;1.2.0,&gt;=1.1.0 not satisfied by version 1.2.0</pre>
