From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: add meta.identifier.cpeParts to a batch of packages
Date: Mon, 28 Sep 2026 12:58:11 +0000
Message-ID: <567827.r5338948242@nixpkgs.nixlore.dev>
In-Reply-To: <567827@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827#pullrequestreview-5338948242
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

wait, hold on - diff itself looks fine, but our commit conventions generally say not having broken commits in between. This PR should be 3 or 4 commits.

- 3proxy cpe
- a2ps cpe
- (activemq finalAttrs)
- activemq cpe

You can fix this by `git rebase master -i` and reordering commits / doing fixups.
