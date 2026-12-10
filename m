From: "thomwiggers" <thomwiggers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Thu, 10 Dec 2026 16:32:59 +0000
Message-ID: <598096.c7592999894@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7592999894
X-GitHub-Login: thomwiggers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210163259.UrPFFZuZE9gsmwNTBcFgqFSjNaGn-Tp0CPGnUEmyogY@z>

I mainly wanted to make sure that there is no grand conspiracy going on here.

Even with MTCs we [don't have _any_ PQ authentication security until clients stop accepting classic certificates](https://datatracker.ietf.org/meeting/126/materials/slides-126-saag-post-quantum-authentication-beating-the-s-curve-00) because of downgrade attacks. Allowing PQ CAs in a hurry today and then breaking CT  does mean we'd be actively making the WebPKI security worse. We (as in the webpki and standards people) do need to develop these PQ-opt-out certificates ASAP.
