From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] llvmPackages_22: init at 22.1.2
Date: Thu, 23 Apr 2026 08:30:49 +0000
Message-ID: <510867.c4302918460@nixpkgs.nixlore.dev>
In-Reply-To: <510867@nixpkgs.nixlore.dev>
References: <510867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510867#issuecomment-4302918460
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the only failing `nixpkgs-vet` checks I see are:

```
Attribute `pkgs.*_22` is a new package with `strictDeps` unset or set to `false`.
Attribute `pkgs.*_22` is a new package with `__structuredAttrs` unset or set to `false`.
```

.. which we shouldn't fix. So it should be ready for review.

FWIW I've been using this patch on x86_64-linux and aarch64-darwin for the past few days with no issues.
