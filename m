From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: sets `GDK_BACKEND=x11` by default
Date: Mon, 28 Sep 2026 10:04:53 +0000
Message-ID: <562979.c5867781713@nixpkgs.nixlore.dev>
In-Reply-To: <562979@nixpkgs.nixlore.dev>
References: <562979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562979#issuecomment-5867781713
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh actually, it can have comma separated values it seems! so we can set `GDK_BACKEND=x11,wayland`so that usually people get the backend upstream expects but it won't break on wayland-only.

That's the idea at least, can you test if that works for you?
