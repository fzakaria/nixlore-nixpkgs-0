From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: 1.5.2-1 -> 1.6.2-1
Date: Fri, 16 Oct 2026 06:18:12 +0000
Message-ID: <574359.c6209397122@nixpkgs.nixlore.dev>
In-Reply-To: <574359@nixpkgs.nixlore.dev>
References: <574359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574359#issuecomment-6209397122
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM. Is there any breaking changes or other changes that should be mentioned in release notes?

Breaking changes: no.

I think most of the changes are minor:  mucommander 1.5.2→1.6.2 adds an alternative SMBJ-based SMB2/3 back end, optional lexicographical sorting, Ctrl-click breadcrumb navigation, YAML custom commands, locale-aware (ICU4J) name sorting, and aarch64 Linux/Windows packages, and fixes a startup NPE, second-tab freezes, and bugs in NTFS filename handling, clipboard name/path copy, and macOS trash.
