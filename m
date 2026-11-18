From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Wed, 18 Nov 2026 17:03:58 +0000
Message-ID: <516682.c6985637205@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-6985637205
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream has finally started paying attention to the OG version!

In the meantime I think I am going to split up the PR. I will take the changes to the og package to a different PR and I am going to merge the logseq_2 in a few days if no one is against it.
I will not be updating the alias of `logseq` to point to `logseq_2` yet, it will only be available as `logseq_2` for a while. Once the OG PR is merged, I will make the `logseq` alias point to it on stable. On unstable I am not sure yet.
