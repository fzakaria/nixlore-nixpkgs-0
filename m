From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: generate metadata correctly for abi variants
Date: Tue, 11 Aug 2026 00:31:31 +0000
Message-ID: <543811.c5247638796@nixpkgs.nixlore.dev>
In-Reply-To: <543811@nixpkgs.nixlore.dev>
References: <543811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543811#issuecomment-5247638796
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've change the default image types because API 37.1 has removed the 4kb memory page images. Updated the docs to match.

I'm not sure that including both 4kb and 16kb images in the default is the best option but at least it gets something. Potentially the default list should also contain `default` so that older images resolve to something.
