From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: 5.2.0 -> 5.3.1
Date: Wed, 30 Sep 2026 16:11:00 +0000
Message-ID: <568673.c5915113210@nixpkgs.nixlore.dev>
In-Reply-To: <568673@nixpkgs.nixlore.dev>
References: <568673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568673#issuecomment-5915113210
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.3 swaps rq-scheduler for `rq cron` and adds a separate scan worker, so the module needs changes too (and rq ≥ 2.12). Superseded by #568721.
