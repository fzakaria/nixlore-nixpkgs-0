From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.django-auditlog: 3.2.1 -> 3.3.0
Date: Sun, 05 Oct 2025 13:35:03 +0000
Message-ID: <448810.c3369063080@nixpkgs.nixlore.dev>
In-Reply-To: <448810@nixpkgs.nixlore.dev>
References: <448810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448810#issuecomment-3369063080
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448810`
Commit: [`f61fa80551954b10f9066d6e652c6d16eb558a2f`](https://github.com/NixOS/nixpkgs/commit/f61fa80551954b10f9066d6e652c6d16eb558a2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f61fa80551954b10f9066d6e652c6d16eb558a2f..pull/448810/head))
Merge: [`be7a776bbfe50b70877d6f4492ab9336ed353dd2`](https://github.com/NixOS/nixpkgs/commit/be7a776bbfe50b70877d6f4492ab9336ed353dd2)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18259118385

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- python312Packages.django-auditlog
- python312Packages.django-auditlog.dist
- python313Packages.django-auditlog
- python313Packages.django-auditlog.dist

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/zh_CN/LC_MESSAGES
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.18.4-py3-none-any.whl
  - django-auditlog~=3.2.1 not satisfied by version 3.3.0</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- python312Packages.django-auditlog
- python312Packages.django-auditlog.dist
- python313Packages.django-auditlog
- python313Packages.django-auditlog.dist

---

Error logs: `aarch64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/zh_CN/LC_MESSAGES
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.18.4-py3-none-any.whl
  - django-auditlog~=3.2.1 not satisfied by version 3.3.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- python312Packages.django-auditlog
- python312Packages.django-auditlog.dist
- python313Packages.django-auditlog
- python313Packages.django-auditlog.dist

---

Error logs: `x86_64-darwin`

paperless-ngx
<pre>processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/da_DK/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /nix/build/nix-7770-403409704/source/src/locale/pt_BR/LC_MESSAGES
/nix/build/nix-7770-403409704/source/dist /nix/build/nix-7770-403409704/source
Unpacking to: unpacked/paperless_ngx-2.18.4...OK
Repacking wheel as ./paperless_ngx-2.18.4-py3-none-any.whl...OK
/nix/build/nix-7770-403409704/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.18.4-py3-none-any.whl
  - django-auditlog~=3.2.1 not satisfied by version 3.3.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- python312Packages.django-auditlog
- python312Packages.django-auditlog.dist
- python313Packages.django-auditlog
- python313Packages.django-auditlog.dist

---

Error logs: `aarch64-darwin`

paperless-ngx
<pre>processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/da_DK/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /nix/build/nix-19272-4184302984/source/src/locale/pt_BR/LC_MESSAGES
/nix/build/nix-19272-4184302984/source/dist /nix/build/nix-19272-4184302984/source
Unpacking to: unpacked/paperless_ngx-2.18.4...OK
Repacking wheel as ./paperless_ngx-2.18.4-py3-none-any.whl...OK
/nix/build/nix-19272-4184302984/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.18.4-py3-none-any.whl
  - django-auditlog~=3.2.1 not satisfied by version 3.3.0</pre>
