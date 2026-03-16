From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 6.4.1 -> 6.5.1, _64gram: 1.1.93 -> 1.1.94
Date: Mon, 16 Mar 2026 22:53:37 +0000
Message-ID: <488922.c4071153745@nixpkgs.nixlore.dev>
In-Reply-To: <488922@nixpkgs.nixlore.dev>
References: <488922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488922#issuecomment-4071153745
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport to 25.11 missing or not planned? 25.11 is stuck on 6.4.1 and 1.1.93 which is not in binary cache anymore.

Also we (almost) never garbage collect the binary cache, so if it's missing, that means it fails to build, not like, expired.
