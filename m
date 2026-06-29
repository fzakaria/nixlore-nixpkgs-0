From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] python3Packages.nltk: 3.9.2 -> 3.9.4
Date: Mon, 29 Jun 2026 15:02:10 +0000
Message-ID: <536474.c4833983332@nixpkgs.nixlore.dev>
In-Reply-To: <536474@nixpkgs.nixlore.dev>
References: <536474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536474#issuecomment-4833983332
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536474 --package python3Packages.nltk`
Commit: `efa477f5626e390d33f04159dcfe7a6e336f6401`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python3Packages.nltk

---

python3Packages.nltk
<pre>
nltk/test/unit/translate/test_bleu.py::TestBLEUvsMteval13a::test_corpus_bleu
nltk/test/unit/translate/test_nist.py::TestNIST::test_sentence_nist
  /nix/var/nix/b/3n3qa5izjmgy6ihffcxg2ssl6b/source/nltk/data.py:388: RuntimeWarning: Security Violation [pathsec.open]: Unauthorized path /nix/store/3kkd7sjk6mqryw5pc3m2rfca1hwlgl6w-wmt15_eval-0-unstable-2024-07-29/models/wmt15_eval/mteval-13a.output
    stream = _secure_open(self._path, &quot;rb&quot;)

nltk/test/unit/translate/test_bleu.py::TestBLEUvsMteval13a::test_corpus_bleu
nltk/test/unit/translate/test_nist.py::TestNIST::test_sentence_nist
  /nix/var/nix/b/3n3qa5izjmgy6ihffcxg2ssl6b/source/nltk/data.py:388: RuntimeWarning: Security Violation [pathsec.open]: Unauthorized path /nix/store/3kkd7sjk6mqryw5pc3m2rfca1hwlgl6w-wmt15_eval-0-unstable-2024-07-29/models/wmt15_eval/ref.ru
    stream = _secure_open(self._path, &quot;rb&quot;)

nltk/test/unit/translate/test_bleu.py::TestBLEUvsMteval13a::test_corpus_bleu
nltk/test/unit/translate/test_nist.py::TestNIST::test_sentence_nist
  /nix/var/nix/b/3n3qa5izjmgy6ihffcxg2ssl6b/source/nltk/data.py:388: RuntimeWarning: Security Violation [pathsec.open]: Unauthorized path /nix/store/3kkd7sjk6mqryw5pc3m2rfca1hwlgl6w-wmt15_eval-0-unstable-2024-07-29/models/wmt15_eval/google.ru
    stream = _secure_open(self._path, &quot;rb&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED nltk/test/unit/test_pickle_load_warnings.py::test_chartparser_app_uses_pickle_load_not_pickle_load_standard - ModuleNotFoundError: No module named &#x27;_tkinter&#x27;
===== 1 failed, 648 passed, 80 skipped, 9 xfailed, 9803 warnings in 19.52s =====</pre>
