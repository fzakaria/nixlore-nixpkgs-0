From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Tue, 19 May 2026 23:54:16 +0000
Message-ID: <521148.c4493184955@nixpkgs.nixlore.dev>
In-Reply-To: <521148@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#issuecomment-4493184955
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't really see why we'd need to do that, if it's just to avoid the `callPackage` restriction. Wouldn't something like this work?

Yeah, I think that would work too. But in our case I would prefer having the `minimal` variant in the same file as the default `fastfetch` package, so we don't again forget to update the overrides when adding a new feature flag, as I mentioned above.
