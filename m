From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: add pythonImportsCheckHook
Date: Sat, 17 Jan 2026 14:44:02 +0000
Message-ID: <481039.c3763944149@nixpkgs.nixlore.dev>
In-Reply-To: <481039@nixpkgs.nixlore.dev>
References: <481039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481039#issuecomment-3763944149
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You raise a good point, I think at one point I found that they had moved where the code initialised such that importing actually ran things that were previously deferred until object construction, but my memory and notes from that time are, at this point, long gone.

In fact, I will note that the other part of the onnxruntime package disables checks in tests (yes, not import checks) for exactly this reason (https://github.com/NixOS/nixpkgs/blob/e5cef7598665c8af54e3a5a2343b132ce191925b/pkgs/by-name/on/onnxruntime/package.nix#L324)
