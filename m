From: "rostby" <rostby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Wed, 13 May 2026 03:13:10 +0000
Message-ID: <490489.c4436825727@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-4436825727
X-GitHub-Login: rostby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an easier way around this other than using something like `$(cat ${config.sops.secrets.app_key.path})` just ran into the same problem
