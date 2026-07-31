From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: graphical corruption on unstable
Date: Fri, 31 Jul 2026 02:00:41 +0000
Message-ID: <547568.c5138381064@nixpkgs.nixlore.dev>
In-Reply-To: <547568@nixpkgs.nixlore.dev>
References: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568#issuecomment-5138381064
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't have even thought to check that, I had enabled that setting years ago when I remember it being required for hardware video decoding. Reset `gfx.webrender.compositor` and `gfx.webrender.compositor.force-enabled` to the default values (false in my case) and the issue seems to have resolved itself. Looking to be an upstream issue after all.
