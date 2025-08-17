From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 19:36:19 +0000
Message-ID: <434360.c3194606925@nixpkgs.nixlore.dev>
In-Reply-To: <434360@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#issuecomment-3194606925
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate if you could wait for my review here. The reason is that Radicle 1.3 now supports Canonical References, which means that one will not have to access tags via a particular namespace anymore in the future. In the next weeks, probably all of the Radicle-hosted packages will switch to Canonical References.

However, such a fetcher should still allow fetching from a particular namespace, in my opinion.

I would like to read through the suggested changes here with a fresh brain, and the implications of Canonical References in mind.
