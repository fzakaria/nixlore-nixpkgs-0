From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 22:51:42 +0000
Message-ID: <589181.c6931783182@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6931783182
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I learned of a way to not duplicate dependency information, nor put in accidental runtime dependencies as I came into the know about `autoPatchelfHook` and how to use it. Thank you for poking me to ponder about it, this should ease the maintainability of the package.
