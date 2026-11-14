From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Sat, 14 Nov 2026 23:09:13 +0000
Message-ID: <588358.c6885670608@nixpkgs.nixlore.dev>
In-Reply-To: <588358@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358#issuecomment-6885670608
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come treefmt assumes that this file is even text? Even file can tell it's "data" meaning binary. It seems like it's not using /usr/share/file/magic just assumes everything is text? That feels like bug to me.
