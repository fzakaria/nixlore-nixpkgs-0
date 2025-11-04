From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: defaultCPEParts: accomodate null pname
Date: Tue, 04 Nov 2025 22:07:25 +0000
Message-ID: <458529.c3488177635@nixpkgs.nixlore.dev>
In-Reply-To: <458529@nixpkgs.nixlore.dev>
References: <458529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458529#issuecomment-3488177635
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Looks like CPE field itself _wasn't_ backported, so this doesn't need backporting after all: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3312693362

There's also discussion around postponing until after 25.11: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3476375331
