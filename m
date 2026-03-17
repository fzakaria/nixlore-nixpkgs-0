From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: use isType for optionType
Date: Tue, 17 Mar 2026 15:34:39 +0000
Message-ID: <499943.c4075903475@nixpkgs.nixlore.dev>
In-Reply-To: <499943@nixpkgs.nixlore.dev>
References: <499943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499943#issuecomment-4075903475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you "un-inline" things in type _constructors_ it may have a small but nonzero cost. This one's static so it's fine.
