From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Sat, 07 Feb 2026 07:50:14 +0000
Message-ID: <487060.r3766585969@nixpkgs.nixlore.dev>
In-Reply-To: <487060@nixpkgs.nixlore.dev>
References: <487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060#pullrequestreview-3766585969
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure if that's really worth it, since `master` is merged into `staging` every 6 hours (actually [via `staging-next`, so it would be 12h at most](https://github.com/NixOS/nixpkgs/blob/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/.github/workflows/periodic-merge-6h.yml)), and merging things into `master` instead of `staging` reduces the potential of conflicts for later contributions.
However, in the long run, it will not make a difference.  I approve this pull request.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
