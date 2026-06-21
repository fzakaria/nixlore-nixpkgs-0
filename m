From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamzen: use installFonts
Date: Sun, 21 Jun 2026 00:45:10 +0000
Message-ID: <522827.c4760458812@nixpkgs.nixlore.dev>
In-Reply-To: <522827@nixpkgs.nixlore.dev>
References: <522827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522827#issuecomment-4760458812
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ttf appear to have technical construction issues, i wouldn't be surprised if st is not equipped to handle it. for example, there are a bunch of overlap errors when validating in fontforge, as well as a nonstandard em size (they are usually powers of 2)

i'm fine just removing the ttf. https://github.com/sunaku/tamzen-font/issues/42 confirms that other people have issues with it.
