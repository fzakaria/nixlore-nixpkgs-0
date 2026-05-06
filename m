From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 06 May 2026 06:20:44 +0000
Message-ID: <442017.c4385595428@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-4385595428
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the "canonicalizing boolean values when `jq` command is available" functionality with the help of unit tests provided in PR #512469.
- #512469

Together with the fact that `libchdr` builds, I'm confident that this PR is ready.

Do you think if I should pull the changes from PR #512469?
Or should I leave them there as we could discuss about the new interface introduced in that PR (e.g., whether we need a different name for the `dontExecuteCMake` flag) after merging this first PR?
