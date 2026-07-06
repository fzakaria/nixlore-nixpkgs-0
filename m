From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.icalendar: use pyprojectVersionPatchHook
Date: Mon, 06 Jul 2026 00:39:39 +0000
Message-ID: <538454.c4888197391@nixpkgs.nixlore.dev>
In-Reply-To: <538454@nixpkgs.nixlore.dev>
References: <538454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538454#issuecomment-4888197391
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

  :x: 2 packages failed to build:

- python313Packages.django-scheduler
- python314Packages.django-scheduler

  :white_check_mark: 49 packages built:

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
- python314Packages.caldav_2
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
- tests.home-assistant-components.caldav
- timeline
- todoman
- topydo
- xandikos
- yokadi

---

python313Packages.django-scheduler
<pre>Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase</pre>

python314Packages.django-scheduler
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
