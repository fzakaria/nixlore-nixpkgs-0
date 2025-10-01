From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Wed, 01 Oct 2025 13:20:53 +0000
Message-ID: <447514.c3356291736@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3356291736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before we ask the Nixpkgs core team to decide what to do here or whether this needs to be escalated by them to the SC or board, we should seek consensus among contributors and the Nixpkgs CI team.

The board doesn't have any say in this, but you're right that it's especially relevant for Nixpkgs because the team needs to be able to be requested for reviews, even if the GitHub team itself would not be Nixpkgs specific. So yeah let's seek consensus locally and ideally also get the approval from the @NixOS/nixpkgs-ci team.

> That's an interesting note. Can you elaborate on your use case?

I already gave the brief [earlier](https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352989347), but Tweag would like to help improve the security and maintain some core packages with multiple people helping out, see e.g. #407077 #427581 #435033. To manage the workload better, we would like to assign a team as a package maintainer, and use the advanced [code review settings](https://docs.github.com/en/organizations/organizing-members-into-teams/managing-code-review-settings-for-your-team) (such as round-robin assignments).

If `@NixOS/<company>` is not acceptable, we're also open to having either `@NixOS/external-organisation/<company>` or even making the name opaque with `@NixOS/external-organization/<hash of the company name>`. The goal is not to get publicity for the company, but rather to get notifications in a controlled manner.
