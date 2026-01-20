From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xsdata: 25.7 -> 26.1
Date: Tue, 20 Jan 2026 18:06:07 +0000
Message-ID: <481988.c3774252336@nixpkgs.nixlore.dev>
In-Reply-To: <481988@nixpkgs.nixlore.dev>
References: <481988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481988#issuecomment-3774252336
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481988`
Commit: `2d5119986466a579f138ef560130fb28fe14a233`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist

  :white_check_mark: 27 packages built:

- babeldoc
- babeldoc.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- maigret
- maigret.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.ifcopenshell
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- python314Packages.ifcopenshell
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata.dist
- sasview
- sasview.dist
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

python313Packages.xsdata-pydantic
<pre>            [
                str(schema),
                &quot;--package&quot;,
                &quot;tests.fixtures.po.models&quot;,
                &quot;--structure-style=single-package&quot;,
                &quot;--output&quot;,
                &quot;pydantic&quot;,
                &quot;--config&quot;,
                &quot;tests/fixtures/pydantic.conf.xml&quot;,
            ],
            catch_exceptions=True,
        )

&gt;       self.assertIsNone(result.exception)
E       AssertionError: SystemExit(2) is not None

tests/test_generator.py:38: AssertionError
=========================== short test summary info ============================
FAILED tests/test_generator.py::PydanticGeneratorTests::test_complete - AssertionError: SystemExit(2) is not None
========================= 1 failed, 4 passed in 0.18s ==========================</pre>
