From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Sun, 11 Oct 2026 15:14:59 +0000
Message-ID: <564869.c6110473966@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#issuecomment-6110473966
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hatch01 Unfree packages are not built by hydra and not cached on cache.nixos.org. We would not be "putting a key in nixpkgs", we would just have the code to get the keys from the official wheel after an explicit opt-in (aka downloading a file and unzipping it). The keys would never come from nixos-owned infrastructure. Whether this is allowed or not is a probably a legal grey area, but IANAL and I'm not going to make this decision.

I'm not really sure if it's legal or not (and it depends on the country ^^), but from what I understand, the project lead seems to be clearly asking that we not include the keys when creating unofficial packages.
I thought I'd honor that request and document the workaround. Since NixOS users are generally pretty tech-savvy, I don't think this is a deal-breaker.
