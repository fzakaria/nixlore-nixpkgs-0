From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: improve `postInstallSaveChecksumPhase`
Date: Fri, 30 Oct 2026 02:34:11 +0000
Message-ID: <579836.c6513540690@nixpkgs.nixlore.dev>
In-Reply-To: <579836@nixpkgs.nixlore.dev>
References: <579836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579836#issuecomment-6513540690
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Subscribing since I had a similar fix in #553534 but if you can get your PR through then I'll remove it from mine.

Sorry, I didn't see your PR before. I'd like to go ahead with the changes in this PR for now because they include adding `set -e`, which is important to make sure we catch similar failure modes in the future, and because this PR already has one approval. But I've also commented on your PR regarding the changes that are not included in my PR here.
