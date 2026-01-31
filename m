From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsepol: 3.8.1 -> 3.9
Date: Sat, 31 Jan 2026 16:47:11 +0000
Message-ID: <425793.r3733013049@nixpkgs.nixlore.dev>
In-Reply-To: <425793@nixpkgs.nixlore.dev>
References: <425793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425793#pullrequestreview-3733013049
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

3.9 is the latest stable release (3.10 is still RC).

libsepol changes are minimal and non-breaking:
- Add `netif_wildcard` policy capability
- Support `genfs_seclabel_wildcard`
- Allow multiple policycap statements
- Introduce neveraudit types
- Various bug fixes (info nodes, CIL declarations, deny rules)

No API breakages.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
