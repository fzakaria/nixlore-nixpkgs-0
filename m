From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 10:52:21 +0000
Message-ID: <457204.c3472492660@nixpkgs.nixlore.dev>
In-Reply-To: <457204@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#issuecomment-3472492660
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the CLI was the quickest way to test.
My goal is to automatize this process. I will probably create a repo where a CI regularly generates a Hydra jobset that can then be consumed by [hydra.nixos-cuda.org](https://hydra.nixos-cuda.org).

I have not yet decided if I will import the nix code or simply use the CLI.
