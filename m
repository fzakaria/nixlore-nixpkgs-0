From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: backport Wayland session cleanup null check
Date: Thu, 30 Jul 2026 19:27:34 +0000
Message-ID: <544742.r4822513674@nixpkgs.nixlore.dev>
In-Reply-To: <544742@nixpkgs.nixlore.dev>
References: <544742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544742#pullrequestreview-4822513674
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patch looks simple enough, so I guess it's fine to apply it here. FWIW, this patch was also backported to the 4.22 stable branch ([merge request](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/10101)), but there hasn't been a 4.22 release with this change yet.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (de357df1792ab8956b11085ea664d0935be9d9fc at the time of writing):
  - Verified that both `gtk4` and `libadwaita` build on `x86_64-linux`
  - Verified basic functionality of the GTK 4 demo application (`gtk4`'s `$dev/bin/gtk4-demo`) and the libadwaita demo application (`libadwaita`'s `$devdoc/bin/adwaita-1-demo`) on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
