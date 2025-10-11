From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] various: replace `types.str` -> `types.path`
Date: Sat, 11 Oct 2025 15:47:52 +0000
Message-ID: <450933.r3327362372@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933#pullrequestreview-3327362372
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:-1: 

I think this is a bad idea.

`types.path` on sensitive data means that if an option is held wrong in the code, the secret gets leaked right into the store.

Considering that the very first change is `passwordFile`, I didn't go through the individual changes.
