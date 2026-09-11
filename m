From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages: add withPackages to coq, refer to fixpoint in withPackages
Date: Fri, 11 Sep 2026 10:19:18 +0000
Message-ID: <561672.c5632993050@nixpkgs.nixlore.dev>
In-Reply-To: <561672@nixpkgs.nixlore.dev>
References: <561672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561672#issuecomment-5632993050
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could improve the [documentation of `rocq-core.withPackages`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rocq.section.md#creating-custom-coq-environments-with-rocq-corewithpackages-coq-withpackages) to provide an example where one of the packages is the one providing the compat binaries.

In passing, I don't explain why https://nixos.org/manual/nixpkgs/unstable/index.html#sec-language-rocq is outdated compared to the source that I linked above...
