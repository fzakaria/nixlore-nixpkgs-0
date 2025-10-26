From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Sun, 26 Oct 2025 12:45:29 +0000
Message-ID: <455663.c3448486726@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3448486726
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have an idea about what could be wrong: missing `pythonNamespace = [ "zope" ]` in zope-exceptions (also in zope-testbrowser but that should be irrelevant here).

Tried this in my local Nixpkgs fork, unfortunately the issue remains
