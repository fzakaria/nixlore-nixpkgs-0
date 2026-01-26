From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cucumber-tag-expressions: 7.0.0 -> 8.1.0
Date: Mon, 26 Jan 2026 17:59:51 +0000
Message-ID: <483674.c3800918665@nixpkgs.nixlore.dev>
In-Reply-To: <483674@nixpkgs.nixlore.dev>
References: <483674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483674#issuecomment-3800918665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483674`
Commit: `0f9989d81486ebcd64e853c619d4ddcd15d91ed4`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- adafruit-nrfutil
- adafruit-nrfutil.dist

  :x: 31 packages failed to build:

- behave (python313Packages.behave)
- behave.dist (python313Packages.behave.dist)
- codechecker
- codechecker.dist
- lue
- lue.dist
- python313Packages.allure-behave
- python313Packages.allure-behave.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.python-docx
- python313Packages.python-docx.dist
- sarif-tools (python313Packages.sarif-tools)
- sarif-tools.dist (python313Packages.sarif-tools.dist)
- python313Packages.sismic
- python313Packages.sismic.dist
- python314Packages.allure-behave
- python314Packages.allure-behave.dist
- python314Packages.behave
- python314Packages.behave.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.python-docx
- python314Packages.python-docx.dist
- python314Packages.sarif-tools
- python314Packages.sarif-tools.dist
- python314Packages.sismic
- python314Packages.sismic.dist
- unstructured-api

  :white_check_mark: 4 packages built:

- python313Packages.cucumber-tag-expressions
- python313Packages.cucumber-tag-expressions.dist
- python314Packages.cucumber-tag-expressions
- python314Packages.cucumber-tag-expressions.dist

---

Error logs: `x86_64-linux`

behave
<pre>  + * A Rule inherits the tags of its Feature
  + * A Scenario inherits the tags of its Feature or Rule.
  + * A Scenario of a ScenarioOutline/ScenarioTemplate inherit tags
  +   from this ScenarioOutline/ScenarioTemplate and its Example table.
  +
  - CURRENT TAG_EXPRESSION: true
  ?                         ----

  + CURRENT TAG_EXPRESSION:
  __CAPTURED_SCENARIO_OUTPUT_END______________________

Failing scenarios:
  features/tags.help.feature:37  Shows current tag-expression without any tags

93 features passed, 1 failed, 0 skipped, 4 untested
58 rules passed, 1 failed, 0 skipped, 1 untested
602 scenarios passed, 1 failed, 10 skipped, 25 untested
3703 steps passed, 1 failed, 74 skipped, 94 untested
Took 0min 43.316s</pre>

python314Packages.behave
<pre>  +
  + TAG-INHERITANCE:
  +
  + * A Rule inherits the tags of its Feature
  + * A Scenario inherits the tags of its Feature or Rule.
  + * A Scenario of a ScenarioOutline/ScenarioTemplate inherit tags
  +   from this ScenarioOutline/ScenarioTemplate and its Example table.
  +
  + CURRENT TAG_EXPRESSION:
  __CAPTURED_SCENARIO_OUTPUT_END______________________

Failing scenarios:
  features/tags.help.feature:37  Shows current tag-expression without any tags

93 features passed, 1 failed, 0 skipped, 4 untested
58 rules passed, 1 failed, 0 skipped, 1 untested
602 scenarios passed, 1 failed, 10 skipped, 25 untested
3703 steps passed, 1 failed, 74 skipped, 94 untested
Took 0min 45.770s</pre>
