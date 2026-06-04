From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] python3Packages.django_6: 6.0.5 -> 6.0.6]
Date: Thu, 04 Jun 2026 18:05:58 +0000
Message-ID: <528045.c4624860026@nixpkgs.nixlore.dev>
In-Reply-To: <528045@nixpkgs.nixlore.dev>
References: <528045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528045#issuecomment-4624860026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528045`
Commit: `7a7d7e916bffa5a694a724e20f08f0ef9e2da6cf`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- pretix
- pretix.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 35 packages built:

- froide-govplan
- froide-govplan.dist
- glitchtip
- healthchecks
- inventree
- inventree.dist
- linkding
- linkding.dist
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.django-cms
- python313Packages.django-cms.dist
- python313Packages.django-formtools
- python313Packages.django-formtools.dist
- python313Packages.django-two-factor-auth
- python313Packages.django-two-factor-auth.dist
- python313Packages.django_6
- python313Packages.django_6.dist
- python313Packages.djangocms-alias
- python313Packages.djangocms-alias.dist
- python313Packages.djangocms-text-ckeditor
- python313Packages.djangocms-text-ckeditor.dist
- python314Packages.django-cms
- python314Packages.django-cms.dist
- python314Packages.django-formtools
- python314Packages.django-formtools.dist
- python314Packages.django-two-factor-auth
- python314Packages.django-two-factor-auth.dist
- python314Packages.django_6
- python314Packages.django_6.dist
- python314Packages.djangocms-alias
- python314Packages.djangocms-alias.dist
- python314Packages.djangocms-text-ckeditor
- python314Packages.djangocms-text-ckeditor.dist

---

Error logs: `x86_64-linux`

pretix
<pre>adding &#x27;pretix/testutils/settings.py&#x27;
adding &#x27;pretix-2026.4.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2026.4.2.dist-info/METADATA&#x27;
adding &#x27;pretix-2026.4.2.dist-info/WHEEL&#x27;
adding &#x27;pretix-2026.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2026.4.2.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2026.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2026.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2026.4.2...OK
Repacking wheel as ./pretix-2026.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 8 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2026.4.2-py3-none-any.whl
  - django-formtools==2.5.1 not satisfied by version 2.6.1</pre>

weblate
<pre>ERROR weblate/trans/tests/test_templatetags.py::TranslationFormatTestCase::test_html_escape - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsRenderTest::test_status_badge - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_templatetags.py::TranslationFormatTestCase::test_search - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_templatetags.py::TranslationFormatTestCase::test_whitespace - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_widgets.py::WidgetsRenderTest::test_svg_badge - django.db.utils.OperationalError: Problem installing fixture &#x27;/build/source...
ERROR weblate/trans/tests/test_templatetags.py::TranslationFormatTestCase::test_whitespace_newline - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_templatetags.py::TranslationFormatTestCase::test_whitespace_special - django.db.utils.OperationalError: out of shared memory
ERROR weblate/trans/tests/test_suggestions.py::SuggestionsTest::test_accept - django.db.utils.OperationalError: out of shared memory
= 315 failed, 6453 passed, 660 skipped, 28 warnings, 47 errors in 693.60s (0:11:33) =
stopping postgresql
waiting for server to shut down....2026-06-04 18:05:41.569 UTC [4286] LOG:  received fast shutdown request
2026-06-04 18:05:41.577 UTC [4286] LOG:  aborting any active transactions
2026-06-04 18:05:41.579 UTC [4286] LOG:  background worker &quot;logical replication launcher&quot; (PID 4292) exited with exit code 1
..2026-06-04 18:05:43.740 UTC [4287] LOG:  checkpoint complete: wrote 2924 buffers (17.8%); 0 WAL file(s) added, 0 removed, 1 recycled; write=126.401 s, sync=1.836 s, total=128.466 s; sync files=962, longest=0.026 s, average=0.002 s; distance=22200 kB, estimate=510294 kB; lsn=0/4604EBE0, redo lsn=0/45D0E0F0
2026-06-04 18:05:43.742 UTC [4287] LOG:  shutting down
2026-06-04 18:05:43.745 UTC [4287] LOG:  checkpoint starting: shutdown immediate
2026-06-04 18:05:44.040 UTC [4287] LOG:  checkpoint complete: wrote 184 buffers (1.1%); 0 WAL file(s) added, 1 removed, 0 recycled; write=0.010 s, sync=0.272 s, total=0.299 s; sync files=70, longest=0.011 s, average=0.004 s; distance=3330 kB, estimate=459597 kB; lsn=0/4604EC58, redo lsn=0/4604EC58
2026-06-04 18:05:44.132 UTC [4286] LOG:  database system is shut down
 done
server stopped</pre>
