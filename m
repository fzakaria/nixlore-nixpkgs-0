From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inskape-extensions.applytransforms: disable failing test
Date: Fri, 23 Jan 2026 15:26:11 +0000
Message-ID: <483091.c3790780700@nixpkgs.nixlore.dev>
In-Reply-To: <483091@nixpkgs.nixlore.dev>
References: <483091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483091#issuecomment-3790780700
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails on line 8 which is an import, so `disabledTests = [ "test_inx_file" ];` has no effect.
```
________________ ERROR collecting tests/test_applytransform.py _________________
tests/test_applytransform.py:8: in <module>
    from inkex.tester.inx import InxMixin
```
