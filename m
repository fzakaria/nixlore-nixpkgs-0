From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: raise max number of fds in g_poll to 4096 on darwin
Date: Sun, 18 Jan 2026 19:14:06 +0000
Message-ID: <474904.c3765628723@nixpkgs.nixlore.dev>
In-Reply-To: <474904@nixpkgs.nixlore.dev>
References: <474904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474904#issuecomment-3765628723
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need a gmalloc based implementation. We'll have to go the upstream first route.
