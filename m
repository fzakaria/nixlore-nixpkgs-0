From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.publicsuffixlist: 1.0.2.20260515 -> 1.0.2.20260529
Date: Fri, 29 May 2026 07:28:15 +0000
Message-ID: <525455.c4572041826@nixpkgs.nixlore.dev>
In-Reply-To: <525455@nixpkgs.nixlore.dev>
References: <525455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525455#issuecomment-4572041826
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525455`
Commit: `3bc9cfea596fea8e36b2bc33571349efcb2cf2dd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pretalx

  :white_check_mark: 6 packages built:

- parsedmarc
- python313Packages.checkdmarc
- python313Packages.publicsuffixlist
- python314Packages.checkdmarc
- python314Packages.publicsuffixlist
- trustymail

---

pretalx
<pre>processing file django.po in /build/source/build/lib/pretalx/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ru/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/cs/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/vi/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ko/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/build/lib/pretalx/locale/ca/LC_MESSAGES

910 static files copied to &#x27;/build/source/src/static.dist&#x27;, 2318 post-processed.
/build/source/dist /build/source
Unpacking to: unpacked/pretalx-2026.1.2...OK
Repacking wheel as ./pretalx-2026.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretalx-2026.1.2-py3-none-any.whl
  - django-formtools~=2.5.1 not satisfied by version 2.6.1</pre>
