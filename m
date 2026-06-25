From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update action to create package bumps
Date: Thu, 25 Jun 2026 19:58:06 +0000
Message-ID: <535351.c4803648072@nixpkgs.nixlore.dev>
In-Reply-To: <535351@nixpkgs.nixlore.dev>
References: <535351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535351#issuecomment-4803648072
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figuring out how to enable maintainers in this regard would create the most noticeable impact.

If a committer has to trigger it it wouldn't really differ from them running nix-update somewhere and then opening the Update PR under their own account since that would already satisfy the "opened by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers)." condition for the merge bot.

Still might be a workflow people would want to use but it probably wouldn't really change anything that meaningful.

But the current delay ryantm-r creates (more or less by accident) also has it's advantages. If for example some malicious new release is created for a project currently there is a chance it can be noticed in time and it wouldn't be enough to become a maintainer for a given package to update it in no time.
