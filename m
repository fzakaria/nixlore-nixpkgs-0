From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] v4l related changes
Date: Fri, 21 Aug 2026 22:18:17 +0000
Message-ID: <452012.c5375984514@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012#issuecomment-5375984514
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, thinking it through right now @Atemu

the goal of this is not to have to build half of QT e.g. when cross compiling and your thing depends on just the v4l libs

in that case, if I use `v4l-utils.lib`, wouldn't it still need to build all of `v4l-utils` and miss the goal entirely?
