From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Wed, 25 Mar 2026 04:26:43 +0000
Message-ID: <487214.c4123244581@nixpkgs.nixlore.dev>
In-Reply-To: <487214@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-4123244581
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so upstream 6.0.0 "stable" is out, and it warns about being unstable when you try to build it with Qt6, which is fun... However, I really want KF5 gone by 26.05, so I think we should still get this in, and people that want the old version can use the flatpak or whatever.

Yeah that sounds good. It's more like there are still many minor Qt6 bugs that the team don't really have capacity to fix yet so it has to be declared as "unstable". I think the removal of KF5 justifies us dropping krita5 in nixpkgs
