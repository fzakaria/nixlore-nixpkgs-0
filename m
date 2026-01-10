From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: drop; maintainers: drop tbwanderer
Date: Sat, 10 Jan 2026 13:39:58 +0000
Message-ID: <478449.c3732791890@nixpkgs.nixlore.dev>
In-Reply-To: <478449@nixpkgs.nixlore.dev>
References: <478449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478449#issuecomment-3732791890
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The project has no license in the [github repository](https://github.com/NotBalds/cwe-client-cli?rgh-link-date=2026-01-09T15%3A52%3A20Z) or in the [Cargo.toml](https://github.com/NotBalds/cwe-client-cli/blob/779e172446afda68f7e4cb971ab3bcc81659546a/Cargo.toml#L6).

That doesn't mean we can't add them. Just set their license to unfree and try to ask the upstream.

https://github.com/NotBalds/cwe-client-cli/blob/v1.0.0-dev/Cargo.toml 1.0.0-dev branch has a license and still has some activity.

Note that if you want to remove a package, you have to add `pkgs/top-level/aliases.nix`.



> Following the removal, @TBWanderer will maintain no packages in the tree so I dropped them as well.

But we need to wait for their response, probably at least a week, before we can deal with this issue.
