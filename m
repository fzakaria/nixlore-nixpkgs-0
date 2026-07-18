From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: `enable = false` doesn't disable run0
Date: Sat, 18 Jul 2026 06:46:56 +0000
Message-ID: <543081.c5010289261@nixpkgs.nixlore.dev>
In-Reply-To: <543081@nixpkgs.nixlore.dev>
References: <543081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543081#issuecomment-5010289261
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether `security.pam.services.systemd-run0.enable = false;` would actually disable it...
