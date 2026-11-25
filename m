From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphics: expose driver runtime closures
Date: Wed, 25 Nov 2026 03:24:11 +0000
Message-ID: <592709.c7151881012@nixpkgs.nixlore.dev>
In-Reply-To: <592709@nixpkgs.nixlore.dev>
References: <592709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592709#issuecomment-7151881012
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I don't like this at all. The information is already in the RPATH, and every other browser handles that just fine. This is both duplicating effort and being imprecise for no reason.
