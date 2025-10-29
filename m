From: "pfmephisto" <pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch: init at 2.9.0
Date: Wed, 29 Oct 2025 10:12:58 +0000
Message-ID: <456693.c3460723162@nixpkgs.nixlore.dev>
In-Reply-To: <456693@nixpkgs.nixlore.dev>
References: <456693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456693#issuecomment-3460723162
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @junjihashimoto since you are the maintainer on the binary build of libtorch would you also like to take maintainership of this source build or do you have any comments on how to improve it? 
I've build it with both CUDA enable and not and it builds though I'm not sure if I messed anything else up. Generally I feel it would be more nix like to link in more of the dependencies, but so far I didn't manage to get it to build with those enabled.
