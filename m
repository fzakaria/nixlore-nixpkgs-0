From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Fri, 19 Dec 2025 10:32:53 +0000
Message-ID: <445481.c3674529062@nixpkgs.nixlore.dev>
In-Reply-To: <445481@nixpkgs.nixlore.dev>
References: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481#issuecomment-3674529062
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I don't see anyone jump in to say it's a terrible idea, I might try the tiny PR to make pullImage discard by default and see if that goes anywhere. Thanks again for the advice.

I'm not an expert in `dockerTools` (or Nix, or Docker, for that matter), too, but my intuition says that *keeping* references from downloaded Docker images is a bad idea, so discarding them is a natural thing!
