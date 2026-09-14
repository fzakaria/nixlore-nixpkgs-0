From: "alpblkba" <alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: mark Darwin unsupported
Date: Mon, 14 Sep 2026 20:37:50 +0000
Message-ID: <562403.c5670474172@nixpkgs.nixlore.dev>
In-Reply-To: <562403@nixpkgs.nixlore.dev>
References: <562403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562403#issuecomment-5670474172
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can inherit `wayland.meta.platforms` and `wayland.meta.badPlatforms` then.

That makes sense. Updated to inherit both platforms and badPlatforms from wayland instead of hardcoding the platform metadata here. Much appreciated!
