From: "yipfluoric" <yipfluoric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Mon, 09 Feb 2026 23:44:06 +0000
Message-ID: <487177.c3874468662@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-3874468662
X-GitHub-Login: yipfluoric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what i can see, you could most likely use the venmic and venbind this has for other clients. other than the aforementioned `CMakeLists.txt`, the only issue i can see is that, this would most likely require other clients to be built by source too. easiest one to do this on would probably be legcord (goofcord is based on this, but unsure if it uses these two because it uses shelter) but past that it may get harder to do afaik.
