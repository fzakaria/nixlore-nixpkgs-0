From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.icalendar: use pyprojectVersionPatchHook
Date: Sat, 04 Jul 2026 19:22:16 +0000
Message-ID: <538454.c4883543788@nixpkgs.nixlore.dev>
In-Reply-To: <538454@nixpkgs.nixlore.dev>
References: <538454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538454#issuecomment-4883543788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538454`
Commit: `33b11279af9b142e7ac075bda1b9227956eb0dcc`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- oncall

  :x: 4 packages failed to build:

- python313Packages.django-scheduler
- python314Packages.caldav_2
- python314Packages.django-scheduler
- tests.home-assistant-components.caldav

  :white_check_mark: 47 packages built:

- autosuspend
- calcure
- calendar-cli
- confy
- errands
- froide
- froide-govplan
- gtg
- home-assistant-custom-components.calendar_export
- home-assistant-custom-components.waste_collection_schedule
- ical2orgpy
- inventree
- khal
- mutt-ics
- open-web-calendar
- pimsync
- python313Packages.bokeh-sampledata
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.django-ical
- python313Packages.hvplot
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.icalevents
- python313Packages.intake
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.caldav
- python314Packages.django-ical
- python314Packages.hvplot
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.icalevents
- python314Packages.intake
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- tandoor-recipes
- timeline
- todoman
- topydo
- xandikos
- yokadi

---

python313Packages.django-scheduler
<pre>Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/v31sy0viji9m2bgk622r97a0sh6r8idy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
Running phase: patchPhase
applying patch /nix/store/c2fk2brwjarnrh0gg3vy8hq78b3zkm2w-index_together.patch
patching file schedule/models/calendars.py
Hunk #1 FAILED at 231.
1 out of 1 hunk FAILED -- saving rejects to file schedule/models/calendars.py.rej
patching file schedule/models/events.py
Hunk #1 FAILED at 92.
Hunk #2 FAILED at 571.
Hunk #3 FAILED at 594.
3 out of 3 hunks FAILED -- saving rejects to file schedule/models/events.py.rej</pre>

python314Packages.caldav_2
<pre>
  Traceback (most recent call last):
    File &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/python3.14/threading.py&quot;, line 1082, in _bootstrap_inner
      self._context.run(self.run)
      ~~~~~~~~~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/python3.14/threading.py&quot;, line 1024, in run
      self._target(*self._args, **self._kwargs)
      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/k53wmn998q3sjynmi2wgmavvhfy63xx4-radicale-3.7.5/lib/python3.14/site-packages/radicale/server.py&quot;, line 334, in serve
      raise RuntimeError(&quot;No servers started&quot;)
  RuntimeError: No servers started

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testSearchWithoutCompType - AssertionError
= 168 passed, 9 skipped, 2 deselected, 1 xfailed, 30 warnings, 1 error in 107.74s (0:01:47) =</pre>
