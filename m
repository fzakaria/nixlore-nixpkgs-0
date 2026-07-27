From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythonMetadataCheckHook: add pythonMetadataCheckName escape-hatch
Date: Mon, 27 Jul 2026 14:42:44 +0000
Message-ID: <546295.c5092766479@nixpkgs.nixlore.dev>
In-Reply-To: <546295@nixpkgs.nixlore.dev>
References: <546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546295#issuecomment-5092766479
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `pname` == `pyproject.toml::project.name` is indeed an invariant you want to enforce for `python3Packages` then consider closing this.

The docs say that they should be the same, and so should the attribute name.
But I definitely want to keep the commit making variables `local`.


> This idea is not limited to cuda or rocm, but can be about any kind of variant the maintainer want to be able to tell apart by pname and not just input hash.

Right but is there a good reason to do so for python3Packages, where you always need to choose your variant inside overrideScope?
