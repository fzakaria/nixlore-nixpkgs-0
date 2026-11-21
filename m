From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: enable strictDeps, enable structuredAttrs, modernize
Date: Sat, 21 Nov 2026 23:20:14 +0000
Message-ID: <591369.r6008825935@nixpkgs.nixlore.dev>
In-Reply-To: <591369@nixpkgs.nixlore.dev>
References: <591369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591369#pullrequestreview-6008825935
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (03650728e5a43b8b7ddac4cdc521fa3bf191b6a8 at the time of writing):
  - Verified that `gtk3{,.passthru.tests}` build on all 3 major platforms
  - Verified basic functionality of the `gtk3-demo` and `gtk3-demo-application` binaries on `x86_64-linux`
  - Skimmed the diffoscope output on `x86_64-linux`, looks like the only changes are store paths and build IDs

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
