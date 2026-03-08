From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crispy-bootstrap5: 2025.6 -> 2026.3
Date: Sun, 08 Mar 2026 13:14:15 +0000
Message-ID: <497561.c4019031056@nixpkgs.nixlore.dev>
In-Reply-To: <497561@nixpkgs.nixlore.dev>
References: <497561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497561#issuecomment-4019031056
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497561`
Commit: `fe85afd33524b290dcfaf593a3f92fd2c427cc32`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 4 packages built:

- python313Packages.crispy-bootstrap5
- python313Packages.crispy-bootstrap5.dist
- python314Packages.crispy-bootstrap5
- python314Packages.crispy-bootstrap5.dist

---

Error logs: `x86_64-linux`

weblate
<pre>File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

471 static files copied to &#x27;/nix/store/68ryx8kya267wjlsisgib29890qp3svr-weblate-5.15.2-static&#x27;.
Compressing... done
Compressed 14 block(s) from 816 template(s) for 6 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.15.2...OK
Repacking wheel as ./weblate-5.15.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 50 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.15.2-py3-none-any.whl
  - crispy-bootstrap5==2025.6 not satisfied by version 2026.3
  - dateparser&lt;1.3.0,&gt;=1.2.0 not satisfied by version 1.3.0
  - regex&lt;2026,&gt;=2024.11.6 not satisfied by version 2026.1.15</pre>
