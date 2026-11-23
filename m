From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/amazon-image: boot read-only images from a UKI and add dm-verity
Date: Mon, 23 Nov 2026 08:39:35 +0000
Message-ID: <590244.r6018630841@nixpkgs.nixlore.dev>
In-Reply-To: <590244@nixpkgs.nixlore.dev>
References: <590244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590244#pullrequestreview-6018630841
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't like this approach. Seems all way too implicit. Completely breaks the usecase of A/B booting sysupdate. This needs to be modular and not so opinionated.
