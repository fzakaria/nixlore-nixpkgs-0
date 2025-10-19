From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydrus: 631 -> 643, add maintainer KunyaKud
Date: Sun, 19 Oct 2025 08:54:31 +0000
Message-ID: <453324.c3419443221@nixpkgs.nixlore.dev>
In-Reply-To: <453324@nixpkgs.nixlore.dev>
References: <453324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453324#issuecomment-3419443221
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame could be a sandboxing issue - Darwin runners use `sandbox = false`.

Old post, but still relevant: https://github.com/NixOS/nix/issues/6049

If a rebuild with `sandbox = false` succeeds, then the PR can proceed
