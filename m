From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/labeler: fix auto-tag backport for .github/actions
Date: Thu, 22 Jan 2026 02:31:46 +0000
Message-ID: <482510.c3782169148@nixpkgs.nixlore.dev>
In-Reply-To: <482510@nixpkgs.nixlore.dev>
References: <482510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482510#issuecomment-3782169148
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cant we just match everything inside .github?

Maybe, but I'd rather consider that in a dedicated PR.

The primary intent of the auto-tag backport is keeping CI consistent across all supported branches. A secondary benefit is having all changes backported makes conflicts less likely in future backports.

However there may still be some non-ci stuff that is branch-specific in `.github/`. Also, things like issue forms and PR templates have no effect outside of the default branch.
