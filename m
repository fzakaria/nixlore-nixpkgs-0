From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icalendar: 6.3.2 -> 7.1.2
Date: Fri, 27 Feb 2026 03:49:15 +0000
Message-ID: <493912.c3970576344@nixpkgs.nixlore.dev>
In-Reply-To: <493912@nixpkgs.nixlore.dev>
References: <493912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493912#issuecomment-3970576344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493912`
Commit: `0e7b9ebadaa0451a05ba91c4bf310205548e442c`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- oncall
- oncall.dist

  :x: 43 packages failed to build:

- calendar-cli
- calendar-cli.dist
- errands
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gtg
- khal
- khal.dist
- khal.doc
- khal.man
- open-web-calendar
- open-web-calendar.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.django-scheduler
- python313Packages.django-scheduler.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-compatibility.dist
- python313Packages.intake
- python313Packages.intake.dist
- python314Packages.caldav
- python314Packages.caldav.dist
- python314Packages.django-scheduler
- python314Packages.django-scheduler.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-compatibility.dist
- python314Packages.intake
- python314Packages.intake.dist
- tests.home-assistant-component-tests.caldav
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- topydo
- topydo.dist
- xandikos
- xandikos.dist

  :white_check_mark: 47 packages built:

- autosuspend
- autosuspend.dist
- autosuspend.doc
- autosuspend.man
- calcure
- calcure.dist
- confy
- home-assistant-custom-components.calendar_export
- home-assistant-custom-components.waste_collection_schedule
- ical2orgpy
- ical2orgpy.dist
- mutt-ics
- mutt-ics.dist
- python313Packages.bokeh-sampledata
- python313Packages.bokeh-sampledata.dist
- python313Packages.icalendar
- python313Packages.icalendar-searcher
- python313Packages.icalendar-searcher.dist
- python313Packages.icalendar.dist
- python313Packages.icalendar.doc
- python313Packages.icalevents
- python313Packages.icalevents.dist
- python313Packages.mergecal
- python313Packages.mergecal.dist
- python313Packages.recurring-ical-events
- python313Packages.recurring-ical-events.dist
- python313Packages.x-wr-timezone
- python313Packages.x-wr-timezone.dist
- python314Packages.bokeh-sampledata
- python314Packages.bokeh-sampledata.dist
- python314Packages.icalendar
- python314Packages.icalendar-searcher
- python314Packages.icalendar-searcher.dist
- python314Packages.icalendar.dist
- python314Packages.icalendar.doc
- python314Packages.icalevents
- python314Packages.icalevents.dist
- python314Packages.mergecal
- python314Packages.mergecal.dist
- python314Packages.recurring-ical-events
- python314Packages.recurring-ical-events.dist
- python314Packages.x-wr-timezone
- python314Packages.x-wr-timezone.dist
- tandoor-recipes
- timeline
- yokadi
- yokadi.dist

---

Error logs: `x86_64-linux`

khal
<pre>      File &quot;/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init__.py&quot;, line 887, in _write_docname
        doctree = env.get_and_resolve_doctree(docname, builder=builder, tags=tags)
      File &quot;/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/environment/__init__.py&quot;, line 699, in get_and_resolve_doctree
        self.apply_post_transforms(doctree, docname)
        ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
      File &quot;/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/environment/__init__.py&quot;, line 776, in apply_post_transforms
        self.events.emit(&#x27;doctree-resolved&#x27;, doctree, docname)
        ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File &quot;/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/events.py&quot;, line 452, in emit
        raise ExtensionError(
        ...&lt;3 lines&gt;...
        ) from exc
    sphinx.errors.ExtensionError: Handler &lt;function process_feed at 0x7fffe69ba700&gt; for event &#x27;doctree-resolved&#x27; threw an exception (exception: &#x27;body&#x27;)

The full traceback has been saved in:
/build/sphinx-err-30poe7st.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

python313Packages.django-scheduler
<pre>Sourcing python-catch-conflicts-hook.sh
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
Running phase: unpackPhase
unpacking source archive /nix/store/v31sy0viji9m2bgk622r97a0sh6r8idy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/setup.py&quot;
Running phase: patchPhase
applying patch /nix/store/c2fk2brwjarnrh0gg3vy8hq78b3zkm2w-index_together.patch</pre>

python313Packages.icalendar-compatibility
<pre>            st: iCalendar data as bytes or string
            multiple: If ``True``, returns list. If ``False``, returns single component.

        Returns:
            Component or list of components

        See Also:
            :doc:`/how-to/custom-components` for examples of parsing custom components
        &quot;&quot;&quot;
        from icalendar.prop import vBroken

        stack = []  # a stack of components
        comps = []
        for line in Contentlines.from_ical(st):  # raw parsing
            if not line:
                continue

            try:
                name, params, vals = line.parts()
            except ValueError as e:</pre>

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

python314Packages.icalendar-compatibility
<pre>
        Attributes like ``.dt`` that the expected type would have
        raise :class:`~icalendar.error.BrokenCalendarProperty`
        with the original parse error chained. Private attributes
        (starting with ``_``) raise normal ``AttributeError`` to
        preserve ``getattr(..., default)`` patterns.
        &quot;&quot;&quot;
        if name.startswith(&quot;_&quot;):
            raise AttributeError(name)
&gt;       raise BrokenCalendarProperty(
            f&quot;Cannot access {name!r} on broken property &quot;
            f&quot;{self.property_name!r} (expected {self.expected_type!r}): &quot;
            f&quot;{self.parse_error}&quot;
        ) from self.parse_error
E       icalendar.error.BrokenCalendarProperty: Cannot access &#x27;longitude&#x27; on broken property &#x27;GEO&#x27; (expected &#x27;vGeo&#x27;): Expected &#x27;float;float&#x27; , got: 12/../../..,123

/nix/store/xfhfj0ngpb5brhgpqj96sirhi3dn3ya2-python3.14-icalendar-7.0.2/lib/python3.14/site-packages/icalendar/prop/broken.py:53: BrokenCalendarProperty
=========================== short test summary info ============================
FAILED icalendar_compatibility/test/test_location.py::test_geo_location_is_also_escaped - icalendar.error.BrokenCalendarProperty: Cannot access &#x27;longitude&#x27; on broken...
========================= 1 failed, 77 passed in 0.68s =========================</pre>

todoman
<pre>
tests/test_cli.py::test_two_events
  /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/inspect.py:924: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if getattr(object, &#x27;__file__&#x27;, None):

tests/test_cli.py::test_two_events
  /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/inspect.py:925: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    return object.__file__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_formatter.py::test_humanized_date[CET-interval0] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
FAILED tests/test_formatter.py::test_humanized_date[CET-interval1] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  19 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
FAILED tests/test_formatter.py::test_humanized_date[HST-interval0] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
FAILED tests/test_formatter.py::test_humanized_date[HST-interval1] - AssertionError: assert &#x27;today&#x27; in &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27;
 +  where &#x27;[ ] 1  8 hours ago Hi human! @default\n&#x27; = &lt;Result okay&gt;.output
= 4 failed, 171 passed, 6 skipped, 10 deselected, 3 xfailed, 24 warnings in 4.57s =</pre>

topydo
<pre>    self.assertEqual(self.output, result)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
AssertionError: &#x27;2 months ago | a month ago | a month ago [88 chars]go\n&#x27; != &#x27;3 months ago | a month ago | a month ago [88 chars]go\n&#x27;
- 2 months ago | a month ago | a month ago |
? ^
+ 3 months ago | a month ago | a month ago |
? ^
  today | in 2 days | in a day |
  4 months ago | | |
  | | |
  | | |
  | | | x 11 months ago

======================================================================
FAIL: test_list_format16 (test.test_list_format.ListFormatTest.test_list_format16)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/unittest/mock.py&quot;, line 1426, in patched
    return func(*newargs, **newkeywargs)</pre>

xandikos
<pre>adding &#x27;xandikos/store/index.py&#x27;
adding &#x27;xandikos/store/memory.py&#x27;
adding &#x27;xandikos/store/vdir.py&#x27;
adding &#x27;xandikos/templates/collection.html&#x27;
adding &#x27;xandikos/templates/principal.html&#x27;
adding &#x27;xandikos/templates/root.html&#x27;
adding &#x27;xandikos-0.3.4.dist-info/licenses/AUTHORS&#x27;
adding &#x27;xandikos-0.3.4.dist-info/licenses/COPYING&#x27;
adding &#x27;xandikos-0.3.4.dist-info/METADATA&#x27;
adding &#x27;xandikos-0.3.4.dist-info/WHEEL&#x27;
adding &#x27;xandikos-0.3.4.dist-info/entry_points.txt&#x27;
adding &#x27;xandikos-0.3.4.dist-info/top_level.txt&#x27;
adding &#x27;xandikos-0.3.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built xandikos-0.3.4-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for xandikos-0.3.4-py2.py3-none-any.whl</pre>
