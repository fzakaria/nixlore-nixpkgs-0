From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 09:57:19 +0000
Message-ID: <572074.c6078633179@nixpkgs.nixlore.dev>
In-Reply-To: <572074@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074#issuecomment-6078633179
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels strange to me to include specific infrastructure for working with a fork, but not actually include the package for that fork. I assume this has to be used by overlaying Agda?

Yes, as shown in the first message. Mikan is unreleased yet and we are planning an initial release in the not-too-distant future. Once released it will probably be on Hackage and thus get included in nixpkgs automatically. In the meantime, our CI provides up-to-date builds for x86_64-linux.

> Let's also just remove `interfaceFile` if it's not used?

It might be used outside of nixpkgs.
