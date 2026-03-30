From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Mon, 30 Mar 2026 01:06:21 +0000
Message-ID: <504426.c4151533111@nixpkgs.nixlore.dev>
In-Reply-To: <504426@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#issuecomment-4151533111
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar

> Note that v2.4.4 just got released: https://github.com/numpy/numpy/releases/tag/v2.4.4 and it'd be nice to verify the changes here work with it too as expected.

```python
>>> import numpy
>>> numpy.__version__
'2.4.4'
>>> numpy.lib.introspect.opt_func_info(func_name="add")["add"]["bbb"]
{'current': 'X86_V3', 'available': 'X86_V3 X86_V2 baseline()'}
```
