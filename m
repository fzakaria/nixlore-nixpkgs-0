From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venera: fix icon
Date: Wed, 04 Mar 2026 00:25:57 +0000
Message-ID: <496294.c3994406911@nixpkgs.nixlore.dev>
In-Reply-To: <496294@nixpkgs.nixlore.dev>
References: <496294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496294#issuecomment-3994406911
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is probably that hicolor/1024x1024/apps does not actually get read atm (its not in the theme index file), this will be fixed in a future PR, I think we will patch hicolor to add this, since we can't rely on pixmaps like other distros. I'd rather leave this alone and fix 1024x1024 all at once, for whatever we decide.
