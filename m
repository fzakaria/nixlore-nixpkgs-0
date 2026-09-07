From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gitea-actions-runner: various fixes
Date: Mon, 07 Sep 2026 13:36:53 +0000
Message-ID: <559010.c5571459455@nixpkgs.nixlore.dev>
In-Reply-To: <559010@nixpkgs.nixlore.dev>
References: <559010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559010#issuecomment-5571459455
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there's a chance that the runners start too quickly, so gitea hasn't been able to create the token file yet. I've modified the test in the other PR to not start the runners on boot, but rather wait for the file and then start them manually with `systemctl`.
