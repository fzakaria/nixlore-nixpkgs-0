From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.12.3 -> 0.12.5
Date: Fri, 17 Oct 2025 05:52:21 +0000
Message-ID: <452000.c3413983767@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000#issuecomment-3413983767
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `nix-store --verify-path /nix/store/04x9sfq554jgzhafdkpyznpk0azglwp0-Extend-rocBLAS-HIP-ISA-compatibility.patch` report anything?

Nothing useful, just that the file doesn't exist.

I'll try rebuilding after a nix store garbage collect; I'll report the results tomorrow. What could cause such corruption of local state, though? I'm not the first to encounter a build error, so the cause may not be uncommon; though that's assuming the errors are actually the same. Could the mere existence of an old package in the nix store cause such a problem? Or just some bug in the nix commands?

In any case, thank you for your help.
