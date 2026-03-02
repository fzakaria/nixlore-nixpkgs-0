From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Mon, 02 Mar 2026 13:04:35 +0000
Message-ID: <491741.c3984278786@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-3984278786
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the original upstream is unmaintained, shouldn't we either switch upstream for the existing derivation (if drop-in replacement) or drop the unmaintained one and throw on usage?

@phaer thanks for looking at this! :heart:

I think it would make sense to drop it or possibly mark it as broken (though it does still compile, so not sure that's the correct approach). This isn't a 1-to-1 replacement, as the binary in this is called `mdbook-linkcheck2`, so I don't think it would be a good idea to swap the existing one with this

There could theoretically be users who are still on mdbook <0.5, that are using it, so I'm not sure what the correct approach is

I'm happy to follow whatever approach you think is best
