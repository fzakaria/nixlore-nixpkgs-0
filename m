From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Fri, 21 Nov 2025 18:01:39 +0000
Message-ID: <426611.c3564092286@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3564092286
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's generally hard to say with much confidence, in the past pyarrow had some releases with breaking changes in the API. At least that does not seem to be the case this time tho. If we go by @mweinelt's nixpkgs-reviews I'd assume that actually more stuff would be working with these bumps and protobuf-unpins applied.
