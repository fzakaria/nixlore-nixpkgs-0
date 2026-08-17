From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mutter: apply patch to fix HDR with 50.4
Date: Mon, 17 Aug 2026 18:30:48 +0000
Message-ID: <553545.r4953451470@nixpkgs.nixlore.dev>
In-Reply-To: <553545@nixpkgs.nixlore.dev>
References: <553545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553545#pullrequestreview-4953451470
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that all of `mutter` and `nixosTests.gnome{,-extensions}` build on `x86_64-linux`
- Tested on a fresh GNOME install in a VM (`x86_64-linux`), didn't notice any obvious issues

cc @theCapypara for HDR testing

Reviewed-by: thunze <thunze@users.noreply.github.com>
