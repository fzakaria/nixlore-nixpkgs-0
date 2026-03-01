From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-capture: init at 1.3.2
Date: Sun, 01 Mar 2026 10:03:16 +0000
Message-ID: <493358.r3871718254@nixpkgs.nixlore.dev>
In-Reply-To: <493358@nixpkgs.nixlore.dev>
References: <493358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493358#pullrequestreview-3871718254
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For the nixos module, please add at least a basic nixos test to check if the service comes up and exposes the expected metrics at `/api/v1/metrics`. The way the module is right now, I suspect it won't be able to collect anything more than CPU, memory and OS information.
