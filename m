From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxcom-extended: init at 8.7.1; openxcom: update, modernize
Date: Wed, 21 Oct 2026 00:06:53 +0000
Message-ID: <575042.c6304632661@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042#issuecomment-6304632661
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the changes, but I think most of it would be better suited as a PR upstream. Not sure how receptive they are, but I think basically all of it should be upstream and not patched here.

Sounds reasonable. I'll look into it. For the package itself, I'm guessing it's mostly just the desktopToDarwinBundle hook?

The palette fix should probably go into sdl12-compat, so I'll investigate that further. The icon bug fix will probably be well received upstream, but the renaming likely won't be. A notice in the wiki or docs should be enough for that, though.
