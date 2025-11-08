From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.disposable-email-domains: 0.0.145 -> 0.0.147
Date: Sat, 08 Nov 2025 09:49:42 +0000
Message-ID: <459674.c3506325731@nixpkgs.nixlore.dev>
In-Reply-To: <459674@nixpkgs.nixlore.dev>
References: <459674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459674#issuecomment-3506325731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459674`
Commit: `bdd71b8cdf12c4ab4d536d04871471d75efbf5da`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 4 packages built:

- python312Packages.disposable-email-domains
- python312Packages.disposable-email-domains.dist
- python313Packages.disposable-email-domains
- python313Packages.disposable-email-domains.dist

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 4 packages built:

- python312Packages.disposable-email-domains
- python312Packages.disposable-email-domains.dist
- python313Packages.disposable-email-domains
- python313Packages.disposable-email-domains.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.disposable-email-domains
- python312Packages.disposable-email-domains.dist
- python313Packages.disposable-email-domains
- python313Packages.disposable-email-domains.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.disposable-email-domains
- python312Packages.disposable-email-domains.dist
- python313Packages.disposable-email-domains
- python313Packages.disposable-email-domains.dist

---

Error logs: `x86_64-linux`

weblate
<pre>File “/build/source/weblate/locale/km/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

478 static files copied to &#x27;/nix/store/03qpp0mmag2b8hdxi8xlfi6hipbcj8rr-weblate-5.14-static&#x27;.
Compressing... done
Compressed 21 block(s) from 1644 template(s) for 12 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.14...OK
Repacking wheel as ./weblate-5.14-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 38 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.14-py3-none-any.whl
  - django-crispy-forms&lt;2.5,&gt;=2.4 not satisfied by version 2.5</pre>

---

Error logs: `aarch64-linux`

weblate
<pre>File “/build/source/weblate/locale/km/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/km/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

478 static files copied to &#x27;/nix/store/z3c2fnqwyasjnix21qs4ircag3zd1cdp-weblate-5.14-static&#x27;.
Compressing... done
Compressed 21 block(s) from 1644 template(s) for 12 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.14...OK
Repacking wheel as ./weblate-5.14-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 50 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.14-py3-none-any.whl
  - django-crispy-forms&lt;2.5,&gt;=2.4 not satisfied by version 2.5</pre>
