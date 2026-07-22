From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu-lint: 1.2.1 -> 1.3.0
Date: Wed, 22 Jul 2026 12:37:18 +0000
Message-ID: <544071.c5045845169@nixpkgs.nixlore.dev>
In-Reply-To: <544071@nixpkgs.nixlore.dev>
References: <544071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544071#issuecomment-5045845169
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the fetcher will work just fine. I was thinking if it would result in an invalid url for `meta.changelog`, but that attr is not defined, so it should be fine.
