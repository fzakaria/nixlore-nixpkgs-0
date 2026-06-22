From: "fengmk2" <fengmk2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Mon, 22 Jun 2026 01:44:09 +0000
Message-ID: <533925.c4764021974@nixpkgs.nixlore.dev>
In-Reply-To: <533925@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925#issuecomment-4764021974
X-GitHub-Login: fengmk2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New packages couldn't be added without a maintainer, see pkgs/Readme.md

Thanks for the catch. I've added myself as maintainer:

- Maintainer-list entry as a separate PR: #534097
- `maintainers = [ fengmk2 ]` here.

Heads up on the red eval: this PR references `lib.maintainers.fengmk2`, which only exists once #534097 lands, so the eval check will stay red until then. I'll rebase onto master after #534097 is merged and it'll go green.
