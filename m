From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: Fix for or-conf
Date: Tue, 01 Sep 2026 08:15:15 +0000
Message-ID: <558488.c5490999819@nixpkgs.nixlore.dev>
In-Reply-To: <558488@nixpkgs.nixlore.dev>
References: <558488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558488#issuecomment-5490999819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`or-tools` fails with:
``` 
431/624 Test #437: python_contrib_check_dependencies ...................................................***Failed    0.32 sec
Traceback (most recent call last):
  File "/build/source/examples/contrib/check_dependencies.py", line 22, in <module>
    from pkg_resources import parse_version
ModuleNotFoundError: No module named 'pkg_resources'
```
