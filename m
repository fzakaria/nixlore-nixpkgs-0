From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytak,adsbcot,aiscot}: update, enable Darwin support, and remove unavailable package
Date: Mon, 23 Nov 2026 00:50:20 +0000
Message-ID: <589337.c7088674096@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337#issuecomment-7088674096
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589337`
Commit: `c83bb8902a0235a6ac867a06928f77d04ab5315e`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.aiscot
- python313Packages.aiscot

  ✅ 4 packages built:

- python313Packages.adsbcot
- python314Packages.adsbcot
- python314Packages.pytak
- python313Packages.pytak

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.aiscot
- python314Packages.aiscot

  ✅ 4 packages built:

- python313Packages.pytak
- python313Packages.adsbcot
- python314Packages.pytak
- python314Packages.adsbcot

---
### `aarch64-darwin`

  ✅ 4 packages built:

- python313Packages.pytak
- python313Packages.adsbcot
- python314Packages.pytak
- python314Packages.adsbcot

---

python314Packages.aiscot
<pre>        cot = aiscot.ais_to_cot(sample_data_pyAISm, known_craft=known_craft)

        assert isinstance(cot, ET.Element)
        assert cot.tag == &quot;event&quot;
        assert cot.attrib[&quot;version&quot;] == &quot;2.0&quot;
        assert cot.attrib[&quot;type&quot;] == &quot;a-f-S-T-A-C-O&quot;
        assert cot.attrib[&quot;uid&quot;] == &quot;MMSI-366892000&quot;

        point = cot.findall(&quot;point&quot;)
        assert point[0].tag == &quot;point&quot;
&gt;       assert point[0].attrib[&quot;lat&quot;] == &quot;37.81691333333333&quot;
E       AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
E
E         - 37.81691333333333
E         + 37.8169

tests/test_functions.py:165: AssertionError
=========================== short test summary info ============================
FAILED tests/test_functions.py::test_ais_to_cot_with_known_craft - AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
========================= 1 failed, 13 passed in 0.34s =========================</pre>

python313Packages.aiscot
<pre>        cot = aiscot.ais_to_cot(sample_data_pyAISm, known_craft=known_craft)

        assert isinstance(cot, ET.Element)
        assert cot.tag == &quot;event&quot;
        assert cot.attrib[&quot;version&quot;] == &quot;2.0&quot;
        assert cot.attrib[&quot;type&quot;] == &quot;a-f-S-T-A-C-O&quot;
        assert cot.attrib[&quot;uid&quot;] == &quot;MMSI-366892000&quot;

        point = cot.findall(&quot;point&quot;)
        assert point[0].tag == &quot;point&quot;
&gt;       assert point[0].attrib[&quot;lat&quot;] == &quot;37.81691333333333&quot;
E       AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
E
E         - 37.81691333333333
E         + 37.8169

tests/test_functions.py:165: AssertionError
=========================== short test summary info ============================
FAILED tests/test_functions.py::test_ais_to_cot_with_known_craft - AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
========================= 1 failed, 13 passed in 0.33s =========================</pre>

---

python313Packages.aiscot
<pre>        cot = aiscot.ais_to_cot(sample_data_pyAISm, known_craft=known_craft)

        assert isinstance(cot, ET.Element)
        assert cot.tag == &quot;event&quot;
        assert cot.attrib[&quot;version&quot;] == &quot;2.0&quot;
        assert cot.attrib[&quot;type&quot;] == &quot;a-f-S-T-A-C-O&quot;
        assert cot.attrib[&quot;uid&quot;] == &quot;MMSI-366892000&quot;

        point = cot.findall(&quot;point&quot;)
        assert point[0].tag == &quot;point&quot;
&gt;       assert point[0].attrib[&quot;lat&quot;] == &quot;37.81691333333333&quot;
E       AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
E
E         - 37.81691333333333
E         + 37.8169

tests/test_functions.py:165: AssertionError
=========================== short test summary info ============================
FAILED tests/test_functions.py::test_ais_to_cot_with_known_craft - AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
========================= 1 failed, 13 passed in 1.14s =========================</pre>

python314Packages.aiscot
<pre>        cot = aiscot.ais_to_cot(sample_data_pyAISm, known_craft=known_craft)

        assert isinstance(cot, ET.Element)
        assert cot.tag == &quot;event&quot;
        assert cot.attrib[&quot;version&quot;] == &quot;2.0&quot;
        assert cot.attrib[&quot;type&quot;] == &quot;a-f-S-T-A-C-O&quot;
        assert cot.attrib[&quot;uid&quot;] == &quot;MMSI-366892000&quot;

        point = cot.findall(&quot;point&quot;)
        assert point[0].tag == &quot;point&quot;
&gt;       assert point[0].attrib[&quot;lat&quot;] == &quot;37.81691333333333&quot;
E       AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
E
E         - 37.81691333333333
E         + 37.8169

tests/test_functions.py:165: AssertionError
=========================== short test summary info ============================
FAILED tests/test_functions.py::test_ais_to_cot_with_known_craft - AssertionError: assert &#x27;37.8169&#x27; == &#x27;37.81691333333333&#x27;
========================= 1 failed, 13 passed in 0.77s =========================</pre>
