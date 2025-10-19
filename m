From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-10-07
Date: Sun, 19 Oct 2025 11:04:13 +0000
Message-ID: <449539.c3419576504@nixpkgs.nixlore.dev>
In-Reply-To: <449539@nixpkgs.nixlore.dev>
References: <449539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3419576504
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures in:

* [cosign@hydra](https://hydra.nixos.org/build/310208223/nixlog/2)
* [fulcio@hydra](https://hydra.nixos.org/build/309836420/nixlog/2)
* [grype@hydra](https://hydra.nixos.org/build/310209553/nixlog/2)
* [spiffe@hydra](https://hydra.nixos.org/build/310152628/nixlog/2)

Just listing the go packages I personally see when running `maintainers/scripts/check-hydra-by-maintainer.nix` against staging-next.

If we can get go 1.25.3 in too that'd be ideal IMO

> go1.25.3 (released 2025-10-13) includes fixes to the crypto/x509 package. See the [Go 1.25.3 milestone](https://github.com/golang/go/issues?q=milestone%3AGo1.25.3+label%3ACherryPickApproved) on our issue tracker for details.

https://github.com/golang/go/issues/75861

Further details here https://github.com/NixOS/nixpkgs/pull/453163#issuecomment-3419574196
