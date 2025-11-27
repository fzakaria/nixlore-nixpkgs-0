From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Thu, 27 Nov 2025 20:41:39 +0000
Message-ID: <464575.c3587227557@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3587227557
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was introduced with: https://github.com/dotnet/sdk/commit/69ae64b372b49f2b09d4bde7dfc35b0508bde082

By using a path relative to the SDK _after_ following the symlinks, it's finding the muxer in dotnet-sdk_10, rather than the one in combinePackages.
