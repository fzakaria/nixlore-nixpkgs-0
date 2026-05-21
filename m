From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.18.1 -> 0.19.0-dev.4
Date: Thu, 21 May 2026 14:26:39 +0000
Message-ID: <522632.c4509232254@nixpkgs.nixlore.dev>
In-Reply-To: <522632@nixpkgs.nixlore.dev>
References: <522632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522632#issuecomment-4509232254
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately this disables `tests::suite` for stable when its not a issue for it but hacking it in temporarily only for unstable doesn't seem worth it.

Hm, could we patch out the tests that require network access instead, so we don't have to disable the entire test suite? On first glance it looks like removing these two lines could be enough: https://github.com/uiua-lang/uiua/blob/fbb12e45065e1235caf8762c126c37b5ec29681e/tests/module.ua#L93-L94
