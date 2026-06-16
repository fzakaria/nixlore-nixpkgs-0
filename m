From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add release note that attr name now needs to be used
Date: Tue, 16 Jun 2026 09:58:48 +0000
Message-ID: <532265.rc3419770821@nixpkgs.nixlore.dev>
In-Reply-To: <532265.patch.438d7b8b3e00@nixpkgs.nixlore.dev>
References: <532265@nixpkgs.nixlore.dev> <532265.patch.438d7b8b3e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532265#discussion_r3419770821
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -338,6 +338,8 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
>  
>  - Support for `reiserfs` in nixpkgs has been removed, following the removal in Linux 6.13.
>  
> +- The NixOS test driver does now expose machines to the testScript using their attr name. Before, the test driver used their `system.name` option value, which defaulted to their attr name, but they can be changed independently.

The wording is a bit ambiguous about what 'attr name' refers to (e.g., the attribute name in the NixOS test definition like `nodes.<name>`). Consider clarifying with the concrete location/name (and optionally a brief example) so readers can immediately map the term to the test API.
