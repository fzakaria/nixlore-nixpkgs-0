From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphosis: 48.2 -> 50.0
Date: Thu, 16 Oct 2025 01:03:40 +0000
Message-ID: <446451.c3408774087@nixpkgs.nixlore.dev>
In-Reply-To: <446451@nixpkgs.nixlore.dev>
References: <446451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446451#issuecomment-3408774087
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails at runtime with
```
Traceback (most recent call last):
  File "/nix/store/y4jhsb31z7cwv2rq3s0nrngxgwqzkawc-morphosis-49.0/bin/.morphosis-wrapped", line 6, in <module>
    runpy.run_module("morphosis")
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "<frozen runpy>", line 229, in run_module
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/y4jhsb31z7cwv2rq3s0nrngxgwqzkawc-morphosis-49.0/lib/python3.13/site-packages/morphosis/__main__.py", line 7, in <module>
    with GLibEventLoopPolicy():
         ~~~~~~~~~~~~~~~~~~~^^
TypeError: 'GLibEventLoopPolicy' object does not support the context manager protocol
```
