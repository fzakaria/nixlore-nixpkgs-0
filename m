From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram-as-tmp: fix boot failure caused by e2fsprogs not available
Date: Wed, 26 Nov 2025 07:41:34 +0000
Message-ID: <465161.c3579872630@nixpkgs.nixlore.dev>
In-Reply-To: <465161@nixpkgs.nixlore.dev>
References: <465161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465161#issuecomment-3579872630
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback, it's very helpful! However, I still have a few minor questions. What if an ext* filesystem isn't used here? Or what if users don't want to add our specified drv but prefer to add their own drv? In my opinion, perhaps adding some assertions to prevent users from building an unbootable system might be more appropriate?
