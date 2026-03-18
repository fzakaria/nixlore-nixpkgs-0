From: "oidro" <oidro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: fix cuda.patch not applying cleanly
Date: Wed, 18 Mar 2026 21:33:06 +0000
Message-ID: <500950.c4085705719@nixpkgs.nixlore.dev>
In-Reply-To: <500950@nixpkgs.nixlore.dev>
References: <500950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500950#issuecomment-4085705719
X-GitHub-Login: oidro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really know how to do the below "Things done" checklist below, please offer guidance and I will do what I can, although I think this "fix" is pretty trivial.

I'm not a seasoned nixpkgs contributor so take my comments with a grain of salt, but:

> Tested basic functionality of all binary files, usually in `./result/bin/`.

For this one, after you've built the package, just run the binary files it produces (in this case, `oidnBenchmark` is an easy one to test as it requires no parameters). If they seem to work properly you can tick the checkbox.

> Tested, as applicable: [...]

`openimagedenoise` has no tests in nixpkgs, so you don't have to check any of these. If the package does have any tests in `passthru`, the linked section on [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) should guide you!

> Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).

This one is out of my wheelhouse. 😅

> Nixpkgs Release Notes

I wouldn't say this change is major or breaking, so no nixpkgs release notes are needed (leave unchecked).

> NixOS Release Notes

This isn't a NixOS module, so neither of these need to be ticked either.

> Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

This is essentially asking if you've read the contributing guidelines/other applicable READMEs and believe your PR fits their criteria. I see no reason to not tick this one, assuming you have read them, of course.

---

Also,

> Took me a while to figure out how to properly create the bug report according to the ticket template

If that was giving you trouble, I believe you don't actually need to create a bug report for a package failure before making the PR to fix it?
