From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.otter-grader: init at 6.1.6; python3Packages.fica: init at 0.4.1
Date: Mon, 11 May 2026 06:41:13 +0000
Message-ID: <512278.c4418146632@nixpkgs.nixlore.dev>
In-Reply-To: <512278@nixpkgs.nixlore.dev>
References: <512278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512278#issuecomment-4418146632
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your detailed review!
I enabled tests for the 2 packages. `python314Packages.otter-grader` on x86_64-linux failed because of [`python314Packages.jupyter-server.x86_64-linux`](https://hydra.nixos.org/build/327600488). Some tests are flaky in darwin sandbox, so I disabled them.
