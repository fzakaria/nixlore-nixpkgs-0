From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Sun, 22 Mar 2026 18:25:41 +0000
Message-ID: <495854.c4106735587@nixpkgs.nixlore.dev>
In-Reply-To: <495854@nixpkgs.nixlore.dev>
References: <495854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854#issuecomment-4106735587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will change it for the next release to look at the previous tag's assets.json--might be able to clean up a lot.

I would not recommend this. It requires way more logic and makes things a lot more brittle.

> I used other update.sh's in the tree, but I'm really unsure what is a 'best practice' setup for a custom update script.

They are custom, so every one has its little quirks.
