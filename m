From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] librewolf-unwrapped: 144.0 -> 144.0.2
Date: Wed, 05 Nov 2025 22:33:53 +0000
Message-ID: <458588.c3493874021@nixpkgs.nixlore.dev>
In-Reply-To: <458588@nixpkgs.nixlore.dev>
References: <458588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458588#issuecomment-3493874021
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this does help. Considering the firefox backport (https://github.com/NixOS/nixpkgs/pull/456586) was unproblematic, I'll go ahead and assume it'll be okay.

`nixpkgs-review` is a helpful tool in some scenarios, but does not provide much of the relevant info here. As a committer, i want to merge things where i feel confident nothing breaks. This PR changes essentially a leaf package, so there are no downstream packages that can break (the thing nixpkgs-review is good at testing for), while it would e.g. not have caught silently ignored patches. It is imo good practice to always document how/what you test, makes reviewing (and opting to hit the merge button) a better-informed decision.
