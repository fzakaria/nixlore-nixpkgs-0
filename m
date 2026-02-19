From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: fix for Darwin
Date: Thu, 19 Feb 2026 04:13:14 +0000
Message-ID: <491927.c3924590666@nixpkgs.nixlore.dev>
In-Reply-To: <491927@nixpkgs.nixlore.dev>
References: <491927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491927#issuecomment-3924590666
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @deftdawg I hope you can test this! I can't. (no mac :( )

Yep, I tested it (briefly) that’s how I discovered it was necessary to resign after patching 😄.

I was able to load a 2.5b model via MLX and ask it what’s up… it responded.

I’ll test it more, maybe see if lms stuff works tomorrow.  But the basics definitely work.
