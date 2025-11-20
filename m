From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Thu, 20 Nov 2025 14:26:10 +0000
Message-ID: <463467.c3558338554@nixpkgs.nixlore.dev>
In-Reply-To: <463467@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#issuecomment-3558338554
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, right. We disallow using aliases inside Nixpkgs. At some point we will have to migrate the base package `knot-resolver`, but we could do this at a later stage.

EDIT: no, whatever. that are only three packages and only for passthrough tests, I rename the packages in them.
