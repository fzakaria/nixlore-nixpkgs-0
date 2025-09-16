From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.holidays: 0.80 -> 0.81
Date: Tue, 16 Sep 2025 18:40:01 +0000
Message-ID: <443481.c3299921048@nixpkgs.nixlore.dev>
In-Reply-To: <443481@nixpkgs.nixlore.dev>
References: <443481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443481#issuecomment-3299921048
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443481`
Commit: `de5a6242e8893fa6c4360e1657a9b2f7891cc3e7`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.arelle
- python312Packages.arelle-headless
- python312Packages.arelle-headless.dist
- python312Packages.arelle-headless.doc
- python312Packages.arelle.dist
- python312Packages.arelle.doc

  :white_check_mark: 12 packages built:

- calcure
- calcure.dist
- home-assistant-component-tests.holiday
- home-assistant-component-tests.workday
- python312Packages.holidays
- python312Packages.holidays.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.holidays
- python313Packages.holidays.dist
- python313Packages.prophet
- python313Packages.prophet.dist

---

Error logs: `x86_64-linux`

python312Packages.arelle
<pre>adding &#x27;tests/unit_tests/arelle/conformance/test_csv_testcase_loader.py&#x27;
adding &#x27;tests/unit_tests/arelle/formula/test_fact_aspects_cache.py&#x27;
adding &#x27;tests/unit_tests/arelle/oim/test_load.py&#x27;
adding &#x27;tests/unit_tests/arelle/plugin/test_plugin_imports.py&#x27;
adding &#x27;tests/unit_tests/arelle/plugin/validate/ESEF/ESEF_Current/test_validate_css_url.py&#x27;
adding &#x27;tests/unit_tests/arelle/utils/validate/test_decorator.py&#x27;
adding &#x27;arelle_release-2.30.25.dist-info/METADATA&#x27;
adding &#x27;arelle_release-2.30.25.dist-info/WHEEL&#x27;
adding &#x27;arelle_release-2.30.25.dist-info/entry_points.txt&#x27;
adding &#x27;arelle_release-2.30.25.dist-info/top_level.txt&#x27;
adding &#x27;arelle_release-2.30.25.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built arelle_release-2.30.25-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for arelle_release-2.30.25-py3-none-any.whl
  - lxml&lt;6,&gt;=4 not satisfied by version 6.0.0</pre>
