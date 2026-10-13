From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.18 -> 0.19
Date: Tue, 13 Oct 2026 23:33:07 +0000
Message-ID: <560095.r5511306900@nixpkgs.nixlore.dev>
In-Reply-To: <560095@nixpkgs.nixlore.dev>
References: <560095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560095#pullrequestreview-5511306900
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

More JSON :p

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (bc55bd404af4b0a6196227390b8668d58cd95a8b at the time of writing):
  - Verified that the package builds on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
  - Built into a decent chunk of reverse dependencies on `x86_64-linux`, didn't notice any problems

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
