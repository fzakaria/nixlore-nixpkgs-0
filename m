From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] servo: 0.7.0 -> 0.8.0
Date: Mon, 09 Nov 2026 17:31:57 +0000
Message-ID: <585514.c6746884792@nixpkgs.nixlore.dev>
In-Reply-To: <585514@nixpkgs.nixlore.dev>
References: <585514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585514#issuecomment-6746884792
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After compiling with Rust 1.98 on this PR, it launches successfully for me

~~I do see quite a few warnings about gstreamer plugins not being loaded because they require glibc 2.43 now, that wasn't the case on servo 0.7.0 on nixos-26.05.~~ That was related to a system variable I had set, ignore :')
