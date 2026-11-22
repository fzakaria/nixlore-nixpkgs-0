From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Sun, 22 Nov 2026 22:58:33 +0000
Message-ID: <591856.r6014808671@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#pullrequestreview-6014808671
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on how far rootless is out there I'll suggest a `CapabilityBoundingSet` to remove the most egregious permissions, if possible.
