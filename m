From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Tue, 09 Sep 2025 22:40:33 +0000
Message-ID: <439374.c3272500097@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374#issuecomment-3272500097
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've fixed all of the tests here, but I'm still trying to figure out how best to address the concerns raised by @roberth. The `lib.getExe` change seems to be even **more** potentially interface changing.
