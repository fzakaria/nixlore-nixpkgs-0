From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.52.1 -> 1.53.0
Date: Tue, 06 Oct 2026 05:04:05 +0000
Message-ID: <567464.r5423983245@nixpkgs.nixlore.dev>
In-Reply-To: <567464@nixpkgs.nixlore.dev>
References: <567464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567464#pullrequestreview-5423983245
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine. changelog looks good, and (after rebasing onto 2fcbad81d6726a829aef8b9a1b3a86bc94245aa7) built `libuv` and a few dependents (`bind`, `libwebsockets`, `python3Packages.gevent`, `uvwasi`) on x86_64-linux. i have reasonable confidence this is solid

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
