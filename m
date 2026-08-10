From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.32.6 -> 2.33.7
Date: Mon, 10 Aug 2026 18:07:24 +0000
Message-ID: <551097.c5244068621@nixpkgs.nixlore.dev>
In-Reply-To: <551097@nixpkgs.nixlore.dev>
References: <551097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551097#issuecomment-5244068621
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was running internal mode JS task runner on NixOS test intentional? I can confirm ENOENT on master branch so passing the test is a progress but if it's not intended we should fix either this package, NixOS module or NixOS test because after this users are going to run internal JS while seemingly configured to run on external.
