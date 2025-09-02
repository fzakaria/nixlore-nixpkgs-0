From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Tue, 02 Sep 2025 12:55:55 +0000
Message-ID: <435345.c3245217504@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3245217504
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally not want to use our own binaries, as frankly that puts us in the same spot where we have to trust the binaries, and we would need to be able to reproduce them if necessary, so it would be easier(imo) to just bootstrap from source. The entire point of this PR, after all, is to bootstrap from source, so even if we use t.n.o instead of go.dev, that still defeats the point in my opinion.
