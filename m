From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Wed, 05 Aug 2026 11:27:54 +0000
Message-ID: <547964.c5191144824@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5191144824
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

std-normalize last version is 9 years old, markdown 11 years old, it's not something we can/should solve easily. Does pinnacle need lua 5.4 ? is it possible to switch to 5.1/5.2 instead ? 
The optimistic me wants to trust alerque and that some projects may get updated.
Till then maybe pinnacle can use its own overrides (removing ldoc dependencies for instance) of the packages in the existing lua set so we dont worry about the general lua package set. I hardly have an opinion here apart from "I dont want us to substitute ourselves to upstream developers".
