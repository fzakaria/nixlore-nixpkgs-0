From: "Milkshiift" <Milkshiift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Fri, 27 Feb 2026 20:52:34 +0000
Message-ID: <487177.c3975039077@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-3975039077
X-GitHub-Login: Milkshiift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the environment variables in https://github.com/Milkshiift/GoofCord/commit/92e7270d92b1a28c743556b8f4fd59afa32499b9
`GOOFCORD_VENMIC_PATH` and  `GOOFCORD_VENBIND_PATH` can now be set to the locations of the .node files.

You can also pass the `--skipTypecheck` argument to the build script to avoid patching tsgo.
