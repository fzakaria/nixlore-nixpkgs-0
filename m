From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 15:47:38 +0000
Message-ID: <456928.c3468695996@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468695996
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope :/
> 
> I’d suggest trying to build it off the attribute set rather than as part of a NixOS configuration and see what happens.

unfortunately i'm running into this because of other software that i have in my system -- ffmpeg, blender, davinci resolve... none of them will build after updating nixpkgs in my flake. i'll report build failures individually if needed.
