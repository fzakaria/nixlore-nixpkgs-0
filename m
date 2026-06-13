From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-language-server: 0.14.28 -> 0.14.29
Date: Sat, 13 Jun 2026 11:16:46 +0000
Message-ID: <531212.c4698363038@nixpkgs.nixlore.dev>
In-Reply-To: <531212@nixpkgs.nixlore.dev>
References: <531212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531212#issuecomment-4698363038
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config hook is not working like it should, after it on the build step its still trying to resolve dependencies that's why things are failing
https://github.com/tree-sapii/nixpkgs-review-gha/actions/runs/27453952689/job/81154736186#step:6:861
