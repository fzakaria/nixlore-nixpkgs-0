From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] simple-revision-control: rename from src to avoid confusion with common src attribute
Date: Thu, 11 Dec 2025 01:49:53 +0000
Message-ID: <467686.c3639689585@nixpkgs.nixlore.dev>
In-Reply-To: <467686@nixpkgs.nixlore.dev>
References: <467686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467686#issuecomment-3639689585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually found another overlay which was broken and this got exposed by this. I think it is fine backporting, as the package also does not have a maintainer and I do not think many people use it intentionally.
