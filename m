From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: fix book cover not showing up due to cache directory defaults to cps path under /nix/store/
Date: Mon, 11 Aug 2025 21:37:46 +0000
Message-ID: <432604.c3176976970@nixpkgs.nixlore.dev>
In-Reply-To: <432604@nixpkgs.nixlore.dev>
References: <432604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432604#issuecomment-3176976970
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But state directory (by default) is also an absolute path though, maybe this was able to pass because of calibre-web itself will try to create it on its own?

Do you think it'd be better to change both state and cache directories to relative path by default in this patch or just leave them as is?
