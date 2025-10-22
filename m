From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The nixpkgs Go package has runtime components compiled with go1.25.0 but allows toolchain to be different versions and Version mismatches are treated as fatal errors instead of warnings.
Date: Wed, 22 Oct 2025 20:00:25 +0000
Message-ID: <454558.c3434013207@nixpkgs.nixlore.dev>
In-Reply-To: <454558@nixpkgs.nixlore.dev>
References: <454558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454558#issuecomment-3434013207
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate a bit on:

> Impact: Prevents Go development for all Nix users across all platforms

That does not appear to match my environments with nixpkgs-provided golang toolchains on various projects. This issue is, at least on NixOS for `x86_64-linux` and `aarch64-linux`, not present. 

So the impact is at least not across all platforms, if the issue is actually stemming from nixpkgs and not from a mixed GOROOT issue.
