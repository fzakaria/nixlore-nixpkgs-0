From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.withPackages: fix null reference on darwin
Date: Mon, 29 Sep 2025 18:31:14 +0000
Message-ID: <447122.c3348471415@nixpkgs.nixlore.dev>
In-Reply-To: <447122@nixpkgs.nixlore.dev>
References: <447122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447122#issuecomment-3348471415
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add a passthru test with the `testers.testVersion` with a wrapped example. Example:
https://github.com/NixOS/nixpkgs/blob/3ba3dc4a2fd4ef7bcdca009db919d97799169ec3/pkgs/by-name/nu/nuspell/package.nix#L52-L58

That'll ensure it doesn't break.
