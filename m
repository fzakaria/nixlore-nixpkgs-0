From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to dynamic renewal days
Date: Tue, 17 Feb 2026 00:26:56 +0000
Message-ID: <479209.r3811055520@nixpkgs.nixlore.dev>
In-Reply-To: <479209@nixpkgs.nixlore.dev>
References: <479209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479209#pullrequestreview-3811055520
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm happy enough with this. ValidMinDays is not used in the cert hash, and the new logic does not induce a mass renewal on all systems.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
