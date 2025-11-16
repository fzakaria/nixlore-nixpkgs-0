From: "ZenIsBestWolf" <ZenIsBestWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 16 Nov 2025 16:54:57 +0000
Message-ID: <459868.c3538944771@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-3538944771
X-GitHub-Login: ZenIsBestWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex The main executable should still be `baballonia`, not `Baballonia.Desktop`. I am not able to reproduce this error when using the main program, how are you executing this?

As for the `.so` files found in `$out/bin`, that's odd, I'm not sure why they are placed there. What step should I go about moving them such that the application can still launch?
