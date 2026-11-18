From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: do not use configureFlagsArray
Date: Wed, 18 Nov 2026 22:37:08 +0000
Message-ID: <590032.c6993686356@nixpkgs.nixlore.dev>
In-Reply-To: <590032@nixpkgs.nixlore.dev>
References: <590032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590032#issuecomment-6993686356
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO these sort of changes aren't really worth the churn as we won't be removing the *Array vars anytime soon, and there's not really much benefit.

Most packages that have this pattern are pretty leafy so there is not that much (CI) churn at least (this is obviously an exception). I just think it's a pity when `structuredAttrs` gets added by rote at the top of those leafy packages without then also updating the stuff related to structured attributes.
