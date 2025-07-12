From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sphinx
Date: Sat, 12 Jul 2025 19:08:58 +0000
Message-ID: <424657.c3065975892@nixpkgs.nixlore.dev>
In-Reply-To: <424657@nixpkgs.nixlore.dev>
References: <424657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424657#issuecomment-3065975892
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't understand how this is succeeding in Hydra. I have so many test failures

I now also get:

```
┃        > FAILED tests/test_intl/test_intl.py::test_xml_warnings - AssertionError: assert 2 == 1
┃        > =========== 1 failed, 2275 passed, 32 skipped, 11 warnings in 26.11s ===========
```

after disabling this other test
