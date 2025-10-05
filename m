From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.django-cors-headers: 4.7.0 -> 4.9.0
Date: Sun, 05 Oct 2025 13:36:27 +0000
Message-ID: <448821.c3369063849@nixpkgs.nixlore.dev>
In-Reply-To: <448821@nixpkgs.nixlore.dev>
References: <448821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448821#issuecomment-3369063849
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448821`
Commit: `2b6eab405f34d642761efb6eed7d51615fc7a392`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 5 packages failed to build:

- paperless-ngx
- paperless-ngx.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 49 packages built:

- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_3)
- python312Packages.django-cors-headers
- python312Packages.django-cors-headers.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python313Packages.django-cors-headers
- python313Packages.django-cors-headers.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- tandoor-recipes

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
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.18.4...OK
Repacking wheel as ./paperless_ngx-2.18.4-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.18.4-py3-none-any.whl
  - django-cors-headers~=4.7.0 not satisfied by version 4.9.0</pre>

weblate
<pre>File “/build/source/weblate/locale/km/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/km/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

478 static files copied to '/nix/store/ffgndbcdynj14d08qj8p3gc2mwis8ylc-weblate-5.13.3-static'.
Compressing... done
Compressed 21 block(s) from 1644 template(s) for 12 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.13.3...OK
Repacking wheel as ./weblate-5.13.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.13.3-py3-none-any.whl
  - django-cors-headers<4.9,>=4.7.0 not satisfied by version 4.9.0</pre>
