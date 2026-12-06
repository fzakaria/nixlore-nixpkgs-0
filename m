From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uploadserver: 6.0.5 -> 6.0.6
Date: Sun, 06 Dec 2026 01:10:23 +0000
Message-ID: <597771.c7448960036@nixpkgs.nixlore.dev>
In-Reply-To: <597771@nixpkgs.nixlore.dev>
References: <597771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597771#issuecomment-7448960036
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 can you test if adding "__darwinAllowLocalNetworking = true" to the derivation makes the tests pass in the darwin sandbox?
