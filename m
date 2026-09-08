From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_3: enable strictDeps, enable structuredAttrs, modernize
Date: Tue, 08 Sep 2026 06:38:01 +0000
Message-ID: <561067.r5138222189@nixpkgs.nixlore.dev>
In-Reply-To: <561067@nixpkgs.nixlore.dev>
References: <561067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561067#pullrequestreview-5138222189
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (cd4578ac641febce7f619649a0ffe0d4b4383466 at the time of writing) on `x86_64-linux`:
  - Verified that the package builds
  - Verified that the build output differences for the outputs `out`, `dev`, and `devdoc` are innocuous

Thanks!

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
