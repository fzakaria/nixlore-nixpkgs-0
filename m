From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotenberg-client: 0.12.0 -> 0.13.0
Date: Sun, 07 Dec 2025 00:10:22 +0000
Message-ID: <465222.c3621397375@nixpkgs.nixlore.dev>
In-Reply-To: <465222@nixpkgs.nixlore.dev>
References: <465222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465222#issuecomment-3621397375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465222`
Commit: `e6f421af58c4dc38bc11ab9716f841023707cdb0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- python312Packages.gotenberg-client
- python312Packages.gotenberg-client.dist
- python313Packages.gotenberg-client
- python313Packages.gotenberg-client.dist

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/src/locale/mk_MK/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.20.0...OK
Repacking wheel as ./paperless_ngx-2.20.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.20.0-py3-none-any.whl
  - gotenberg-client~=0.12.0 not satisfied by version 0.13.0</pre>
