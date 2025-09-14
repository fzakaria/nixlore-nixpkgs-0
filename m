From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 16.10.4 -> 16.11.0
Date: Sun, 14 Sep 2025 16:28:30 +0000
Message-ID: <442364.c3289669543@nixpkgs.nixlore.dev>
In-Reply-To: <442364@nixpkgs.nixlore.dev>
References: <442364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442364#issuecomment-3289669543
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442364`
Commit: `f8636ad67f10500e519feccabf3f228ee48c612a`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist

---

Error logs: `aarch64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/zh_CN/LC_MESSAGES
processing file django.po in /build/source/src/locale/da_DK/LC_MESSAGES
processing file django.po in /build/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.18.4...OK
Repacking wheel as ./paperless_ngx-2.18.4-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.18.4-py3-none-any.whl
  - ocrmypdf~=16.10.0 not satisfied by version 16.11.0</pre>
