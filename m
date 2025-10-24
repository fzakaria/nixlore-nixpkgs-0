From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Fri, 24 Oct 2025 08:56:47 +0000
Message-ID: <450451.c3441940133@nixpkgs.nixlore.dev>
In-Reply-To: <450451@nixpkgs.nixlore.dev>
References: <450451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450451#issuecomment-3441940133
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the reformat in a separate commit would be better for `git-blame-ignore-revs`, although the diff is small enough that we may not need to ignore it in git-blame this time.

That said, CI seems to be confused by having the reformat and update in a single commit:

> Note: Please make sure to update ci/pinned.json separately from changes to other packages.
