From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.97.1 -> 1.98.0
Date: Wed, 26 Aug 2026 11:27:15 +0000
Message-ID: <554749.c5424608176@nixpkgs.nixlore.dev>
In-Reply-To: <554749@nixpkgs.nixlore.dev>
References: <554749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554749#issuecomment-5424608176
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, reckenrode observed this too. i spent some time trying to debug/work around this yesterday, with no luck (though i don't know much about macos; i got access to a macos builder for the first time yesterday). im going to tentatively propose a revert, and we can reintroduce this update if someone can iron out the issues.
