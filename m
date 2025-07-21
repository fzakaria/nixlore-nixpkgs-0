From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Mon, 21 Jul 2025 23:07:37 +0000
Message-ID: <426432.c3099800791@nixpkgs.nixlore.dev>
In-Reply-To: <426432@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#issuecomment-3099800791
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 

Interesting, looks like tailwindcss is segfaulting on x86_64 darwin: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16419670555/job/46394482490#step:6:389
