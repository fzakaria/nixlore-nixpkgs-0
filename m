From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix build
Date: Tue, 27 Oct 2026 19:57:14 +0000
Message-ID: <578975.c6452149565@nixpkgs.nixlore.dev>
In-Reply-To: <578975@nixpkgs.nixlore.dev>
References: <578975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578975#issuecomment-6452149565
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Second, if you look at [the tracking issue](https://github.com/NixOS/nixpkgs/issues/577387), other packages have taken the approach of simply "reverting" `patchelf` instead, going back to v0.15.2 until the fixed version is merged into Nixpkgs. I suggest also taking that approach, since it feels a lot cleaner than shuffling around files just so `autoPatchelfHook` cannot find them. This would also avoid having to add `zlib` to the FHS environment.

all done
