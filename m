From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvfs: security issues < 1.61.90
Date: Wed, 02 Sep 2026 17:46:15 +0000
Message-ID: <559071.c5513872065@nixpkgs.nixlore.dev>
In-Reply-To: <559071@nixpkgs.nixlore.dev>
References: <559071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559071#issuecomment-5513872065
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.61.90 is an unstable version. All fixes were backported to 1.60.x and are included in 1.60.2, see also the CVE "affected products" tables.

Relevant upstream commits on the `master` (unstable / currently 1.61.x) branch are:

- https://gitlab.gnome.org/GNOME/gvfs/-/commit/070e5e4223c97f7e793a342ba6e64df1095ccb0d (via [!340](https://gitlab.gnome.org/GNOME/gvfs/-/merge_requests/340))
- https://gitlab.gnome.org/GNOME/gvfs/-/commit/072a7e02d11f5b7dfa324b70dd0e16d60f9b9e60 (via [!340](https://gitlab.gnome.org/GNOME/gvfs/-/merge_requests/340))
- https://gitlab.gnome.org/GNOME/gvfs/-/commit/d9a59b8e385189b4783d9b66ca475f530fb26693 (via [!340](https://gitlab.gnome.org/GNOME/gvfs/-/merge_requests/340))
- https://gitlab.gnome.org/GNOME/gvfs/-/commit/5ab77256f9c071c7c99a5298db1729cf143bff05 (via [!336](https://gitlab.gnome.org/GNOME/gvfs/-/merge_requests/336))

Corresponding upstream commits on the `gnome-50` (stable / 1.60.x) branch are:

- https://gitlab.gnome.org/GNOME/gvfs/-/commit/25add8b5103384c7edc8ad74722ed93eb3f6f077
- https://gitlab.gnome.org/GNOME/gvfs/-/commit/81525b2c917950554255784542674222bfee797d
- https://gitlab.gnome.org/GNOME/gvfs/-/commit/015bf91450370a0717b91742feeb8f22e8b0243e
- https://gitlab.gnome.org/GNOME/gvfs/-/commit/ea1322daab1979b30cf96b3e39ed6db5e45fc041

We're on 1.60.2 on both unstable (since https://github.com/NixOS/nixpkgs/pull/550562) and stable (since https://github.com/NixOS/nixpkgs/pull/550867), so we should be good.
