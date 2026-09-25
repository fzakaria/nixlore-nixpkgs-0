From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Fri, 25 Sep 2026 15:49:55 +0000
Message-ID: <559645.c5835281918@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#issuecomment-5835281918
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ethancedwards8 @HigherOrderLogic What would you like to see changed for a :+1: from you on this?

The implementation of this looks fine to me. 

Not to disparage any work done here, but I guess I just reject the premise that this is necessary. I especially don't think it's useful or beneficial. 

Instead, I think what's likely to happen if this is adopted is large amounts of bike shedding about:
1. Should this new meta item be mandatory for every new package?
2. Should we backfill existing packages?
3. How do we handle contradictions?
4. What happens if a maintainer has an opinion about one of the above, but a reviewer disagrees?
5. Do we create a new category for every special package? 
6. Arguments about package B belonging in categories X, Y, Z, but then another use saying they belong in F, x, Z, but not Y. 

I just don't view any of these as productive use of contributor or maintainer time. 

Additionally, when new users observe these categories and are confused as to why not every package has the correct metadata, we have to explain the above.

Things like this, I guess. If you can convince me of the points above, then maybe I can 👍
