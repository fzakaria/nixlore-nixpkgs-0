From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otpclient: 4.2.0 -> 5.1.1; libcotp: 3.1.1 -> 4.1.0
Date: Tue, 30 Jun 2026 20:53:50 +0000
Message-ID: <514497.c4847829148@nixpkgs.nixlore.dev>
In-Reply-To: <514497@nixpkgs.nixlore.dev>
References: <514497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514497#issuecomment-4847829148
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of which.. @kybe236 We should probably target [v5.1.1](https://github.com/paolostivanin/OTPClient/releases/tag/v5.1.1) [paolostivanin/OTPClient@v5.0.6...v5.1.1](https://github.com/paolostivanin/OTPClient/compare/v5.0.6...v5.1.1)
> 
> More security fixes but they did migrate to a new database version that's incompatible to the old version once migrated; so probably a warning is in order for this

Done. I also can’t reproduce the password prompt issue anymore with 5.1.1.

Also, I don’t think there’s a good way to warn users about the database changes I don't really think it's a breaking change in the nixpkgs release notes sense either.
