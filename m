From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Thu, 19 Feb 2026 20:17:38 +0000
Message-ID: <484374.c3929726911@nixpkgs.nixlore.dev>
In-Reply-To: <484374@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#issuecomment-3929726911
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was this so hastily merged if the problem was [known since 2022](https://github.com/NixOS/nixpkgs/pull/198113)? As far as I can tell, Grafana only changed a comment in their sample configuration? This is a breaking change with no notification period and an unclear migration path.
