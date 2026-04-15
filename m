From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix icon by adding 512x512 image
Date: Wed, 15 Apr 2026 16:29:51 +0000
Message-ID: <508397.c4253754571@nixpkgs.nixlore.dev>
In-Reply-To: <508397@nixpkgs.nixlore.dev>
References: <508397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508397#issuecomment-4253754571
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark Thanks for the suggestion. I agree there is some duplication, but here it’s just a simple `magick convert ... -resize 512x512 ...`; adding a helper (define + wire up + call) doesn’t really reduce complexity, so I’d prefer to keep it explicit for now.
