From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dawarich: 1.16.0 -> 1.19.0
Date: Wed, 28 Oct 2026 21:47:53 +0000
Message-ID: <579621.c6481502258@nixpkgs.nixlore.dev>
In-Reply-To: <579621@nixpkgs.nixlore.dev>
References: <579621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579621#issuecomment-6481502258
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Freika/dawarich/releases/tag/1.17.0
https://github.com/Freika/dawarich/releases/tag/1.18.0
https://github.com/Freika/dawarich/releases/tag/1.18.1

Could you update to 1.19.0 too? Seems to have been released meanwhile: https://github.com/Freika/dawarich/releases/tag/1.19.0

---

I held off updating this because the 1.17.0 changelog mentions changes to sidekiq, but from what it seems we can still run it separately and tbh I think we should. We can revisit in the future if we want to give the option to run it "embedded" like upstream.

@hesiod what do you think regarding the breaking changes? My experience with past NixOS releases is that we can be more lenient for leaf packages as is the case. I'm also not sure the irreversible migration would be enough of a "breaking change" as afaict no manual action is needed and no features are removed.
