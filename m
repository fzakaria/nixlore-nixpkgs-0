From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: add support for __structuredAttrs & strictDeps
Date: Tue, 14 Apr 2026 12:02:38 +0000
Message-ID: <509888.c4243706805@nixpkgs.nixlore.dev>
In-Reply-To: <509888@nixpkgs.nixlore.dev>
References: <509888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509888#issuecomment-4243706805
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `buildEnv` recently got a refactor merged into staging, And the changes here are in conflict with the changes done in `staging`/`staging-next`.
> 
> See #432957 and #434815 for those changes.

Thanks for the links. Indeed the changes here are probably redundant and will most certainly conflict. I will check if I still have an issue in https://github.com/NixOS/nixpkgs/pull/509199 when these PRs will reach `master`.
