From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: ensure build info pointing to dev outputs is removed
Date: Fri, 24 Apr 2026 14:30:41 +0000
Message-ID: <512074.c4313946178@nixpkgs.nixlore.dev>
In-Reply-To: <512074@nixpkgs.nixlore.dev>
References: <512074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512074#issuecomment-4313946178
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer the 1st version, and I think `remove-references-to` should be used only in cases where we are too lazy to find the references in the source code. This is superior IMO because this way we can track along with upstream releases whether this part of the source code is removed - we have `--replace-fail` and `remove-references-to` doesn't have (as far as I know).

`remove-references-to` is now gone all together.  Everything is now patched in the source code.
