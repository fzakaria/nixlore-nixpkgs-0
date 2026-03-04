From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: pin boost to fix build
Date: Wed, 04 Mar 2026 08:57:59 +0000
Message-ID: <496084.c3996161711@nixpkgs.nixlore.dev>
In-Reply-To: <496084@nixpkgs.nixlore.dev>
References: <496084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496084#issuecomment-3996161711
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The override would look like this, which should be roughly the same as what this PR does (assuming pkgs is unstable)
> 
> ```nix
> (pkgs.codeblocksFull.override { boost = pkgs.boost187; })
> ```

Oh hey, I tried this on my server and it works! Codeblock launches and seems to be ok:)
