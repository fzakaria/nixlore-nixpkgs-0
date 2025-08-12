From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 14:53:02 +0000
Message-ID: <433057.c3179697058@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179697058
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, I think the outcome that I am hoping for from this discussion is more of "We don't intend to explicitly test with Nix 2.18". I don't want to go that way (testing Nix 2.18), I'd like us to commit to the "we test everything that is available in Nixpkgs" approach.

Whether we use features or minver for the sanity check, I don't really care - it just resonated with me a lot when it was pointed out that minver doesn't make much sense conceptually anymore.
