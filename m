From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Fri, 27 Feb 2026 16:36:17 +0000
Message-ID: <428084.c3973901878@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3973901878
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Realistically the questions that need to be answered can only be answered experimentally by converting a bunch of services. If that should happen on a branch before getting merged, sure.

Everyone knows that importing all modules and using `enable = ...` is dogshit non-modular software engineering that would not be accepted except but for the fact that it is grandfathered in. Now we finally have a solution to that, *and* potentially also to rampant NixOS vs Home Manager vs Nix Darwin copypasta. This is really good! Let's try to find process that doesn't involve in waiting decades more before these problems are finally fixed.
