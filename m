From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlock: init at 1.3.0, nixos/airlock: init module
Date: Thu, 10 Sep 2026 14:45:33 +0000
Message-ID: <558423.c5620555009@nixpkgs.nixlore.dev>
In-Reply-To: <558423@nixpkgs.nixlore.dev>
References: <558423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558423#issuecomment-5620555009
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, added a NixOS service module at `services.displayManager.airlock` integrating it with `greetd` using `cage` by default.
