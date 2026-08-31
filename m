From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox*: set up cpe identifiers, purl urls
Date: Mon, 31 Aug 2026 14:47:17 +0000
Message-ID: <558399.r5067831863@nixpkgs.nixlore.dev>
In-Reply-To: <558399@nixpkgs.nixlore.dev>
References: <558399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558399#pullrequestreview-5067831863
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the existing CPEs for Firefox I'm seeing on https://cpe.gcve.eu/?vendor_q=mozilla&product_q=firefox&purl_q=&part= that seems fine.

I'm not too sure about the purlParts. It does not feel inaccurate but I'm asking myself if we should prefer referring the Git repository and tag instead. Maybe @h0nIg has an opinion on this?
