From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate-chrome: 0.8.0 -> 1.2.0
Date: Thu, 02 Oct 2025 09:03:44 +0000
Message-ID: <434011.c3360010188@nixpkgs.nixlore.dev>
In-Reply-To: <434011@nixpkgs.nixlore.dev>
References: <434011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434011#issuecomment-3360010188
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `yt-dlp` will soon require `1.2.0` or higher version of `curl-impersonate-chrome` to work with YouTube (according to https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3358130664):

> Youtube has been increasingly trying to prevent any software outside of browsers to work. This is no longer a nice-to-have feature, it is going to be a requirement very soon apparently.

Would it be possible to make an exception and backport this?

Looking at https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20curl-impersonate-chrome&type=code, basically no one within nixpkgs itself is going to be affected

Looking at a global search at https://github.com/search?q=curl-impersonate-chrome%20language%3Anix&type=code, it's all just nixpkgs forks (with few exceptions), so if anyone outside of nixpkgs uses this package, there are very few of them, and they could use a workaround if needed

I personally think it's worth making an exception here, as `yt-dlp` is a really big package, and having it break on stable (soonish potentially) will be pretty shitty for many users
