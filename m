From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.8.20 -> 0.4.8.21
Date: Tue, 18 Nov 2025 23:27:58 +0000
Message-ID: <462970.c3549867302@nixpkgs.nixlore.dev>
In-Reply-To: <462970@nixpkgs.nixlore.dev>
References: <462970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462970#issuecomment-3549867302
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#463034 is a manual backport of this to 25.05. Opened that since this is a medium-severity remote crash and DoS fix that should reach stable, and an automated bot cherry pick will not work since the derivation has changed significantly between 25.05 and unstable. Would appreciate if whoever looks at this could also merge that :3
