From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtksourceview{3,4,5}: enable __structuredAttrs and strictDeps
Date: Fri, 31 Jul 2026 13:07:42 +0000
Message-ID: <538088.r4828720058@nixpkgs.nixlore.dev>
In-Reply-To: <538088@nixpkgs.nixlore.dev>
References: <538088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538088#pullrequestreview-4828720058
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `gtksourceview{3,4,5}` build on `x86_64-linux`
- Verified that all of `gummi`, `sushi`, and `gnome-text-editor` (reverse dependencies of `gtksourceview{3,4,5}`) build on `x86_64-linux`
- Verified basic functionality of all of `gummi`, `sushi`, and `gnome-text-editor` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
