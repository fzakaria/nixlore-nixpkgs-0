From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Fri, 01 May 2026 19:56:23 +0000
Message-ID: <515095.c4361326295@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4361326295
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be fixed if we moved the definition of the `nixos-test-driver` package into the python packages. Are you open to transform your PR towards that? It also seems we would not need the other changes.

Yup! See the latest changes I just pushed--I'm not sure exactly what you meant by "other changes":
- restored `readOnly = true` on the `pythonTestDriverPackage`
- removed `by-name` entry for `nixos-test-driver`
- I tried restoring `buildPythonApplication` but I don't think (?) that's correct under `pythonXPackages`, and also does not compose correctly w/ `python3.withPackages ...`
