From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Fri, 19 Dec 2025 12:46:33 +0000
Message-ID: <470112.c3674956514@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3674956514
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source being down is one thing, but IIUC the primary problem isn't the reliability of the source (after a while they will get cached) but the fact that the fetcher is succeeding despite missing some repos?

It seems that we should:
1. Open a bug report for the fetcher.
2. (Once the source is somewhat online) post an update with a hash that we have carefully checked is a complete fetch.
    - Maybe we can add an explicit check that all repos are there in the downstream code?
