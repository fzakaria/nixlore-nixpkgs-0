From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jasp-desktop: 0.96.0 -> 0.97.1, add module fetcher script
Date: Tue, 09 Jun 2026 04:18:16 +0000
Message-ID: <520562.r4455264487@nixpkgs.nixlore.dev>
In-Reply-To: <520562@nixpkgs.nixlore.dev>
References: <520562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520562#pullrequestreview-4455264487
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is great, update script also looks good. We could unbreak `rPackages.mle_tools` so that hydra builds jasp-desktop, I checked it all builds and runs fine. Happy to do this and merge now or fix `mle_tools` later.

Reviewed-by: jbedo <jbedo@users.noreply.github.com>
