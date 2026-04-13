From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Mon, 13 Apr 2026 18:51:36 +0000
Message-ID: <464575.c4238842246@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4238842246
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the potential fix on top of the cleanup work I've been doing, so it's stuck in that pr (https://github.com/NixOS/nixpkgs/pull/504538) for now:

apply muxer patch: https://github.com/NixOS/nixpkgs/pull/504538/changes/b3106b966bcb49d107779aca4de9c6deeb84c5a4

set DOTNET_HOST_PATH in combinePackages: https://github.com/NixOS/nixpkgs/pull/504538/changes/969a707ba9dec03a946a8453426fd532d6d200f9
