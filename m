From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Fri, 13 Nov 2026 08:48:50 +0000
Message-ID: <586525.c6848347450@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6848347450
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this was a flake outside of nixpkgs I would probably agree with adding this even just as a part of workflow. But in nixpkgs I think we also have a responsibility to keep footprint of our stuff proportional to it's importance considering whole scope of nixpkgs. And this to me seems like it's adding a lot of bloat and tings that would puzzle average nixpkgs maintainer who might not be as familiar with elm ecosystem. So my opinion is that we should not be adding this to nixpkgs at least at this point in time. But it still exist outside of nixpkgs as something maintainers of this specific part of nixpkgs can use to test their changes. Like it's own repo exposing flake or default.nix that can be pointed to specific revision of nixpkgs (wip PR). But I would not go further than that at least for now. 90k loc is a quite a lot for niche toolchain to add just for testing.
