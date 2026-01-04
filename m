From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Sun, 04 Jan 2026 16:23:52 +0000
Message-ID: <476283.c3708223951@nixpkgs.nixlore.dev>
In-Reply-To: <476283@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#issuecomment-3708223951
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should make this unconditional on staging.

I can still do this if you prefer, but for now I've changed it to check if the extension differs.  This should still fix windows <-> non-windows cross builds, without causing mass rebuilds on other cross configs.
