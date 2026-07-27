From: "fcosanabria" <fcosanabria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Mon, 27 Jul 2026 21:58:49 +0000
Message-ID: <544077.c5097263741@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-5097263741
X-GitHub-Login: fcosanabria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My intent here is to support Linux only for now. Upstream’s tested configuration and our dependencies (webkitgtk_4_1, GNOME wrapping) are Linux‑focused.

For now I prefer to mark the package as Linux‑only (meta.platforms = lib.platforms.linux) so CI doesn’t attempt darwin builds. I’m happy to follow up with Darwin support later (add darwin guards, find macOS equivalents for webkitgtk, and test on darwin) if you’d like the package to be advertised as Unix. Please let me know if you want me to pursue Darwin support now or if keeping it Linux‑only is acceptable.
