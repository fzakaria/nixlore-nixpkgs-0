From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 18:48:02 +0000
Message-ID: <565284.rc4057751873@nixpkgs.nixlore.dev>
In-Reply-To: <565284.rc4057644914@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.rc4057644914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4057751873
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh

No, it isn't because the `'^release-(.*)'` tags don't actually contain the bazel-generated backages. The update script resolves those tags to revs on the synthetic `go` branch. The existing comment in this file explained that vaguely.
