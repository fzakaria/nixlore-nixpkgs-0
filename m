From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Sat, 24 Jan 2026 16:31:35 +0000
Message-ID: <483352.c3795005741@nixpkgs.nixlore.dev>
In-Reply-To: <483352@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#issuecomment-3795005741
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose you can fix it by making the hash conditioned by the stdenv platform.

That's that I went for now, but I have no system to test darwin builds on. And I cannot find other packages doing it like that. Looking into previously reported issues, this may also be related to instable FODs on Darwin: https://github.com/NixOS/nixpkgs/pull/422975 ... `fetcherVersion = 2` may solve it as well.
