From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] teapot: update src
Date: Mon, 09 Mar 2026 14:45:40 +0000
Message-ID: <471926.c4024302602@nixpkgs.nixlore.dev>
In-Reply-To: <471926@nixpkgs.nixlore.dev>
References: <471926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471926#issuecomment-4024302602
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This pull request failed to evaluate on `aarch64-darwin`.](https://github.com/NixOS/nixpkgs/actions/runs/20330976253/job/58405924496?pr=471926) Looking through those logs, it doesn’t look like this pull request did anything to break evaluation on `aarch64-darwin`. Instead, it looks like there was some sort of error with the CI system that has nothing to do with the changes from this pull request. Hopefully, the error will go away if we rerun the evaluation:

@ofborg eval
