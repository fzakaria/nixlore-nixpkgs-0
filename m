From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] vala: 0.56.18 -> 0.56.19
Date: Mon, 10 Aug 2026 19:11:50 +0000
Message-ID: <550857.r4900142279@nixpkgs.nixlore.dev>
In-Reply-To: <550857@nixpkgs.nixlore.dev>
References: <550857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550857#pullrequestreview-4900142279
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.05` and `staging-26.05` (8ec2a51e6d247c5e9ced533d45cfd406920b6f1f at the time of writing) on `x86_64-linux`:
  - Verified that `vala` builds
  - Verified that `vala.override { withGraphviz = true; }` builds
  - Verified that `gnome-clocks` builds
  - Verified basic functionality of `gnome-clocks`

Reviewed-by: thunze <thunze@users.noreply.github.com>
