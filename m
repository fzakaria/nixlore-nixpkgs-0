From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Mon, 30 Mar 2026 13:38:08 +0000
Message-ID: <504509.c4155116819@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4155116819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann you mentioned in [#500056 (comment)](https://github.com/NixOS/nixpkgs/pull/500056#issuecomment-4064172790) we should try to update to Stackage Nightly - is there any indication for when Stackage will do Stackage 25?

I don't know, but I don't think it really matters to us, we can just use nightly for a bit. It doesn't feel like we are gaining much with continuing to bump LTS while we probably do want newer versions of pandoc etc. rather sooner than later (though 9.12 default for 26.05 doesn't seem doable anymore).
