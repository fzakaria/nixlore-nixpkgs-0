From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arf: init at 0.6.0
Date: Thu, 17 Sep 2026 13:45:57 +0000
Message-ID: <507808.c5715410626@nixpkgs.nixlore.dev>
In-Reply-To: <507808@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808#issuecomment-5715410626
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brancengregory thank you for crafting this PR.
I get that creating a wrapper would be beneficial in some situations, but we can also create the wrapper in a follow up PR and just merge this as a stand-alone package to begin with isn't it?

However, the CI shows that this needs small adjustments so that it passes. Do you have time to take a look at that? First thing would be to add `__structuredAttrs = true;` to package.nix.
