From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.87 -> 0.9.88
Date: Sat, 18 Oct 2025 12:28:42 +0000
Message-ID: <453148.c3418396321@nixpkgs.nixlore.dev>
In-Reply-To: <453148@nixpkgs.nixlore.dev>
References: <453148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453148#issuecomment-3418396321
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't wanna make fetchers platform dependent, cuz we'd have to have different hashes for each platform, which is painful for everyone.

I think the idea is to rather exclude deps from unsupported platforms (e.g. windows), so they'll be filtered out from all of the ones we do support, thus giving us the same hash. But that could also be painful on its own, since you need to make sure that the filtering is correct.
