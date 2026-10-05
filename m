From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Mon, 05 Oct 2026 16:14:00 +0000
Message-ID: <548442.c5998403425@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-5998403425
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LucasTavaresA Ok I re-checked the code. Looks like extending the list would be the "cleanest" way to handle it right now. Do you mind opening a PR with your diff?
