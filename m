From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 12:43:30 +0000
Message-ID: <429972.c3144458355@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3144458355
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to include the cracklib changes.

Bashless kbd depends on https://github.com/legionus/kbd/issues/138 and that's why I removed the disallowedRequisites commit.

An alternative would be to not directly depend on kbd in systemd. However I wouldn't know which path to use. `/run/current-system/sw/bin` doens't work as it's not available in the initrd.
