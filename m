From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspellDicts.en: 2020.12.07-0 -> 2026.02.25-0
Date: Mon, 25 May 2026 04:31:15 +0000
Message-ID: <496165.c4531517068@nixpkgs.nixlore.dev>
In-Reply-To: <496165@nixpkgs.nixlore.dev>
References: <496165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496165#issuecomment-4531517068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496165`
Commit: `1bbe255dbe3699db41ce3ac62477a0907dc3e74b`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- codespell
- codespell.dist
- troubadix
- troubadix.dist

  :white_check_mark: 12 packages built:

- aspellDicts.en
- aspellDicts.en-computers
- aspellDicts.en-science
- ding
- perlPackages.TextAspell (perl5Packages.TextAspell)
- perlPackages.TextAspell.devdoc (perl5Packages.TextAspell.devdoc)
- python313Packages.aspell-python
- python313Packages.aspell-python.dist
- python314Packages.aspell-python
- python314Packages.aspell-python.dist
- retext
- retext.dist

---

Error logs: `x86_64-linux`

codespell
<pre>testpaths: codespell_lib/tests
plugins: cov-nixpkgs-stub-1.0.0, dependency-0.6.0
collected 119 items / 62 deselected / 57 selected

codespell_lib/tests/test_dictionary.py .F.....F......................... [ 57%]
........................                                                 [100%]

=================================== FAILURES ===================================
_ test_dictionary_formatting[/build/source/codespell_lib/tests/../data/dictionary.txt-in_aspell0-in_dictionary0] _
codespell_lib/tests/test_dictionary.py:81: in test_dictionary_formatting
    raise AssertionError(msg)
E   AssertionError:
E   error &#x27;woker&#x27; should not be in aspell dictionaries (en, en_GB, en_US, en_CA, en_AU) for dictionary /build/source/codespell_lib/tests/../data/dictionary.txt
_ test_dictionary_formatting[/build/source/codespell_lib/tests/../data/dictionary_en-GB_to_en-US.txt-in_aspell6-in_dictionary6] _
codespell_lib/tests/test_dictionary.py:81: in test_dictionary_formatting
    raise AssertionError(msg)
E   AssertionError:
E   error &#x27;colouration&#x27; should be in aspell dictionaries (en_GB) for dictionary /build/source/codespell_lib/tests/../data/dictionary_en-GB_to_en-US.txt
------------- generated xml file: /build/source/junit-results.xml --------------
================= 2 failed, 55 passed, 62 deselected in 22.68s =================</pre>
