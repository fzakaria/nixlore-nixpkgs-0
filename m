From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.3 -> 16.0.4; forgejo-lts: 15.0.7 -> 15.0.8
Date: Thu, 10 Sep 2026 21:39:44 +0000
Message-ID: <561910.c5625804948@nixpkgs.nixlore.dev>
In-Reply-To: <561910@nixpkgs.nixlore.dev>
References: <561910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561910#issuecomment-5625804948
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing some ai-assisted research into the failing aarch64-linux tests. I ran them on my bigger VM and they failed in the same way they failed last patch update (the `specialisation/gitea-actions-runner/bin/switch-to-configuration test` exits status code 4). https://github.com/NixOS/nixpkgs/pull/561999 passes on aarch64-linux for me now, going to make sure it passes on x86_64-linux as well before cleaning it up.
