From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Fri, 18 Sep 2026 18:47:58 +0000
Message-ID: <562003.c5734668341@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-5734668341
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow this update broke using nushell as a login shell for some reason. Nushell complains about an unexpected operator when passing ``--in-login-shell`` to ``start-cosmic`` provided by ``cosmic-session``

Upstream knows about it and doesn't plan to fix it:
https://github.com/pop-os/cosmic-session/issues/219

Still interesting to know though
