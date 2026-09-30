From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.100.1 -> 1.102.1
Date: Wed, 30 Sep 2026 11:12:22 +0000
Message-ID: <568471.c5910004883@nixpkgs.nixlore.dev>
In-Reply-To: <568471@nixpkgs.nixlore.dev>
References: <568471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568471#issuecomment-5910004883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This stops at 1.102.1 instead of the latest 1.103.0, which requires `mcp>=2.2.0,<3`. nixpkgs has mcp 1.29.0, and mcp 2 is breaking for a lot of things in nixpkgs.

Just package it separately, but we can take this update for now.

> @erikarvstedt @Flakebi for the failures on paperless ngx

I am mostly maintaining paperless-ngx.
