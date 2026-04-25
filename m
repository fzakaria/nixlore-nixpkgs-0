From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2026.418.0 -> 2026.425.0
Date: Sat, 25 Apr 2026 13:22:06 +0000
Message-ID: <511950.c4319699748@nixpkgs.nixlore.dev>
In-Reply-To: <511950@nixpkgs.nixlore.dev>
References: <511950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511950#issuecomment-4319699748
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not able to build osu-lazer with nugetDeps from osu-lazer.fetch-deps and I'm not really sure why. So I decided to manually edit the deps.json a bit. Not sure if it's acceptable.
> 
> I think this is a regression in the dotnet tooling as I get new entries in `deps.json` with the previous `osu-lazer` version which doesn't build. It's fine to edit it by hand for now but we should find out what caused this.

First bad commit is bfc94a6c9e64bffc75e3d936413209c42b3b7923, cc @corngood
