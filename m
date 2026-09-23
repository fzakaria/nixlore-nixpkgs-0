From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Wed, 23 Sep 2026 19:50:22 +0000
Message-ID: <565394.c5801836220@nixpkgs.nixlore.dev>
In-Reply-To: <565394@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#issuecomment-5801836220
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see how it would be unintuitive, but new package PRs should get the label (assuming they haven't been added to a place covered in the owner file). Adopting an unmaintained package should also get the label. The intent is to apply the label to any PR that doesn't have an *existing* maintainer, because nobody will otherwise be summoned to review those PRs.

Maybe I should have named it ‘no existing maintainer’ or something?
