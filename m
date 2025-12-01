From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openobserve
Date: Mon, 01 Dec 2025 05:00:41 +0000
Message-ID: <466672.c3594544678@nixpkgs.nixlore.dev>
In-Reply-To: <466672@nixpkgs.nixlore.dev>
References: <466672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466672#issuecomment-3594544678
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error also suggests `RUSTFLAGS="-C target-cpu=native"`. I haver no idea which one is better.

I am somewhat nervous about requiring AES and SSE2, gut feeling is that this should work without...

How do you mark it unavailable for platforms without AES?
