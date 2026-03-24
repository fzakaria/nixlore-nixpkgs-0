From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: fix fetchCargoVendor path, add version check, fix license
Date: Tue, 24 Mar 2026 15:00:45 +0000
Message-ID: <503055.c4118996615@nixpkgs.nixlore.dev>
In-Reply-To: <503055@nixpkgs.nixlore.dev>
References: <503055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503055#issuecomment-4118996615
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look at this!

> Looking good! Btw, how did you find out the license has changed? I haven't noticed... Good catch! I will try to call the merge bot (as a maintainer) but it may or may not succeed: @NixOS/nixpkgs-merge-bot merge

Sometimes, when making routine changes like adding `versionCheckHook`, I manually check if `meta.license` is still accurate. This has proven to be useful quite a few times now!
