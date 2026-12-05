From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/acme: default keyType policy
Date: Sat, 05 Dec 2026 20:47:12 +0000
Message-ID: <597512.c7445107711@nixpkgs.nixlore.dev>
In-Reply-To: <597512@nixpkgs.nixlore.dev>
References: <597512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597512#issuecomment-7445107711
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks to me like that test is checking that the module works correctly when passing through a non-default value, and it's just a coincidence that the non-default value is Lego's default...

Yes, that may very well be the case. OTOH, i could not tell how this test would catch issues with the module's defaults.

Either way, i would join your proposal if somebody from the maintainers would chip in on this one, as i'm unsure as to why the NixOS ACME maintainers have diverted from Lego's defaults.

I am not an expert in ciphersuites by any means, i just came across this while looking up my crypto situtation in light of last days "findings".
