From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Fri, 12 Dec 2025 22:57:07 +0000
Message-ID: <469384.c3648434382@nixpkgs.nixlore.dev>
In-Reply-To: <469384@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3648434382
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it's fine as far as the update is concerned.

About the error, the manual says the daemon will drops privileges and performs all actions as `squashuser` when using `allsquash`. Since "nobody" should have no permissions at all, it makes sense that it fails.
I'm not sure why anyone would want to do this, though.
