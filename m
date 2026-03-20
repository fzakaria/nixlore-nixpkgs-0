From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 20 Mar 2026 17:38:45 +0000
Message-ID: <446307.c4099837293@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4099837293
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds weird. Why does it need `state` now? o.O

I am not really sure. I kept getting errors on the services when rebuilding the config after starting to use your module. When I looked into it, it was caused by CrowdSec failing to read the hub directory and pointing to that one.

Edit: I am also using an updated version of the package as this PR, not the current nixpkgs one.
