From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 12:56:21 +0000
Message-ID: <450864.rc2422810899@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422679485@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422679485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422810899
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-teams.sh b/ci/get-teams.sh

While we don't use it directly, I think [C4](https://rfc.zeromq.org/spec/42/) has better wording:
- 2.3.3: A patch MUST adhere to the code style guidelines of the project if these are defined.
- 2.4.14: Maintainers SHALL NOT make value judgments on correct patches.
- 2.4.18: Any Contributor who has value judgments on a patch SHOULD express these via their own patches.

"Value judgement" here is how you might value the testability/development workflow of node better, but I value the simplicity/runnability of bash more. There's more arguments to be made for either, but there's no clear winner, and our [community values](https://nixos.org/values/) also don't give a clear direction on this.
