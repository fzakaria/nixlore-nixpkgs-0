From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressDrv: add an option to remove compressed sidecars if larger
Date: Tue, 17 Nov 2026 23:25:23 +0000
Message-ID: <553656.c6964007917@nixpkgs.nixlore.dev>
In-Reply-To: <553656@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656#issuecomment-6964007917
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pleas clarify -- do you object to the change itself, or `compressDrvWeb` in general? Or is `changes required` because of the eval of filenames in shell context (easy to fix), or a higher-level concern?
> 
> If you feel like it's a bad approach (it's ok, won't take offense), we can also freeze/mark it deprecated ; it's small enough for everyone to implement their own derivation.

It's the impl; my sense is that this has one use in-tree, and it didn't justify the complexity, and the impl was unsafe... so I ended up at "mmmmm maybe not" 🙂 

I'd appreciate in an updated PR an example from out of tree that demonstrates what you're accomplishing.

I think a PR which is adaptive -- in other words, doesn't compress what doesn't need compressing, but keeps the same file format no matter what -- would be the most ideal.
