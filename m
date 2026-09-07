From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: fix build on musl
Date: Mon, 07 Sep 2026 22:59:53 +0000
Message-ID: <560357.c5576446103@nixpkgs.nixlore.dev>
In-Reply-To: <560357@nixpkgs.nixlore.dev>
References: <560357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560357#issuecomment-5576446103
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did you test this?

I have a musl system where i set my triple to x86_64-unknown-linux-musl with `localSystem.config`, pretty sure pkgsMusl is equivalent to that as well though ^^

that tests dynamically linked musl, not static (which appears to be broken because of libglvnd)
