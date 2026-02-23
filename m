From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Mon, 23 Feb 2026 22:43:48 +0000
Message-ID: <491086.c3947756836@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3947756836
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contents of update.nix are still not good; nix-update is not being used properly. Have you read `nix-update --help`? Why were these functions created in the first place? `package_dir` shouldn't be hardcoded; the nix command should be able to get the required path. I think update scripts need to be simple and flexible. Please feel free to ask if you have any questions.
