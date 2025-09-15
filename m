From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Mon, 15 Sep 2025 20:09:02 +0000
Message-ID: <442479.c3293742336@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3293742336
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of special `*RPATH` variables should be necessary? There must be a bug in set up hooks. Sorry I didn't acquaint with the posts in the issue yet, tbd
> […](#)
> On 12 September 2025 21:26:16 UTC, "nix-owners[bot]" ***@***.***> wrote: @nix-owners[bot] requested your review on: [NixOS/nixpkgs#442479](https://github.com/NixOS/nixpkgs/pull/442479) cudaPackages: patch for issue#434096.

Took another look, and you were right. I've modified the setup hook, and explained the issue with unquoted semicolons in the PR description.
