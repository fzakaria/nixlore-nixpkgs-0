From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update radicle domains
Date: Fri, 24 Apr 2026 09:13:10 +0000
Message-ID: <512757.rc3136661856@nixpkgs.nixlore.dev>
In-Reply-To: <512757.rc3131929760@nixpkgs.nixlore.dev>
References: <512757@nixpkgs.nixlore.dev> <512757.rc3131929760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512757#discussion_r3136661856
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml

So, what does this mean for this PR and how it moves forward? I would be in favor of changing this PR, so that it does not touch the automatically imported Typst package metadata. The reason is that we don't know if and when upstream decides to merge @Defelo's patch, so as @RossSmyth said it would effectively be reverted anyway. When upstream merged the patch, I assume the change will automatically land in nixpkgs after some time anyway. Also, TBH I would prefer if updating all the other locations changed in this PR would not be complicated by waiting for upstream.
