From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Wed, 25 Nov 2026 22:50:21 +0000
Message-ID: <584981.c7176845922@nixpkgs.nixlore.dev>
In-Reply-To: <584981@nixpkgs.nixlore.dev>
References: <584981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584981#issuecomment-7176845922
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver additionally, the `+  stripExclude = [ "fteplug_*.so" ];` part doesn't appear to actually avoid what you're trying to do. At least, it still does the zip corrections.
