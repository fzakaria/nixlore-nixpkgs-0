From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Tue, 06 Oct 2026 12:50:51 +0000
Message-ID: <548442.c6016642638@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-6016642638
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I will see to rework it to have the possibility to add local exceptions, that was already in my todo list.

> the same variable can need different handling in different context, and it is not sustainable to have every niche fix to be a mass-rebuild.

To be fair, within nixpkgs they are not that many different usages.
