From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Sun, 26 Oct 2025 00:37:09 +0000
Message-ID: <455663.c3447898435@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3447898435
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea about what could be wrong: missing `pythonNamespace = [ "zope" ]` in zope-exceptions (also in zope-testbrowser but that should be irrelevant here).
But I can't reproduce the error. Can you give me an exact command to run, including which path vulnix should scan?
```
$ vulnix run result
Usage: vulnix [OPTIONS] [PATH]...
Try 'vulnix --help' for help.

Error: Invalid value for '[PATH]...': Path 'run' does not exist.
```
