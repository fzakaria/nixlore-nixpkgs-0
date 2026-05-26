From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator: 0.48.0 -> 0.49.0
Date: Tue, 26 May 2026 00:23:16 +0000
Message-ID: <490417.c4538386620@nixpkgs.nixlore.dev>
In-Reply-To: <490417@nixpkgs.nixlore.dev>
References: <490417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490417#issuecomment-4538386620
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

operator and MCP packages could probably be refactored into a single package with an alias

or maybe we could just link the update scripts together, so they don't fall out of sync
right now, this is blocking ryantm's update to 0.50 (https://r.ryantm.com/log/fluxcd-operator/2026-05-24.log), so i'm just gonna merge it

can refactor in the future
