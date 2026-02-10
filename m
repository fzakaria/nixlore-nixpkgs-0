From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] symlinkJoin: to extendMkDerivation, enable finalAttrs
Date: Tue, 10 Feb 2026 22:59:11 +0000
Message-ID: <489233.c3881181345@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233#issuecomment-3881181345
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, I've mainly been doing them as I come across working on them for other things. 

My guess is other people are doing the same, or out of annoyance that the builder they are using doesn't support `finalAttrs`.

I don't think there's a ton left. Most of the derivation builders in `trivial` cannot be migrated since they use curried args. Then many of the lang-specific builders are already there, there's not too many left to migrate.
