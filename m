From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: 0.56.18 -> 0.56.19
Date: Mon, 03 Aug 2026 20:53:41 +0000
Message-ID: <548397.r4848472393@nixpkgs.nixlore.dev>
In-Reply-To: <548397@nixpkgs.nixlore.dev>
References: <548397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548397#pullrequestreview-4848472393
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (7acf45fcfe8c52cb11074436bf69f59616597295 at the time of writing) on `x86_64-linux`:
  - Verified that `vala` builds
  - Verified that `vala.override { withGraphviz = true; }` builds
  - Verified that `gnome-clocks` builds
  - Verified basic functionality of `gnome-clocks`

Reviewed-by: thunze <thunze@users.noreply.github.com>
