From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Wed, 14 Oct 2026 16:42:31 +0000
Message-ID: <573890.c6173408641@nixpkgs.nixlore.dev>
In-Reply-To: <573890@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#issuecomment-6173408641
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think making a generic “accelerators” key makes sense. One reason being that it’s possible for a target platform to actually have any number of them at the same time and a user may want to prioritize them (ex. a desktop with both Intel iGPU and an Nvidia external GPU: both LevelZero and Cuda are available, but you’d want to prioritize Cuda).
