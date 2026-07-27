From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythonMetadataCheckHook: add pythonMetadataCheckName escape-hatch
Date: Mon, 27 Jul 2026 13:45:14 +0000
Message-ID: <546295.c5092127621@nixpkgs.nixlore.dev>
In-Reply-To: <546295@nixpkgs.nixlore.dev>
References: <546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546295#issuecomment-5092127621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * to handle pypi and package name mismatches

Explain. The package name should always match the name on PyPI.



> * e.g. `*-cuda` or `*-rocm` pname variants

That's not a good idea in the Python package set and should be handled via `.override`. I don't see a need to change the pname.



> * to help spot debug, test and intermediate builds that should not get propagated (i.e. gradio.sans-reverse-dependencies)

What's wrong with dontCheckPythonMetadata there?
