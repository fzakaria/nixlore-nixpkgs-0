From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: 0.34.2 -> 0.35.1
Date: Sat, 21 Nov 2026 23:46:04 +0000
Message-ID: <590980.r6008929758@nixpkgs.nixlore.dev>
In-Reply-To: <590980@nixpkgs.nixlore.dev>
References: <590980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590980#pullrequestreview-6008929758
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] source hash matches the v0.35.1 tag
- [x] diff is only version and hash (`vendorHash = null`, deps are vendored upstream)
- [x] follows current style guide

Nit, non-blocking: `rev = "v${finalAttrs.version}"` could be `tag`.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
