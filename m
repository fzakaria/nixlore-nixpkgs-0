From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin: installBinaryPackage Add install darwin binary tests
Date: Tue, 23 Sep 2025 08:32:36 +0000
Message-ID: <441396.c3322948457@nixpkgs.nixlore.dev>
In-Reply-To: <441396@nixpkgs.nixlore.dev>
References: <441396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441396#issuecomment-3322948457
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt #293498 now contains changes—I've kept them in [a separate commit](https://github.com/NixOS/nixpkgs/pull/293498/commits/7a473d36240b0ebdc29414ffc005702be1cfc1b4) for the time being—to support use of `finalAttrs` with `darwin.installBinaryPackage`.

While testing these changes with the helpful tests added in this PR the tests failed with: 
```
error: the value being indexed in the selection path 'darwin.installBinaryPackage.tests.pkg' at 'darwin.installBinaryPackage' should be a set but is a function: «lambda @ ~Developer/nixpkgs/lib/customisation.nix:845:9»
```

Happy to take a look at this together…
