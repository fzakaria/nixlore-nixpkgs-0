From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zammad: 7.2.3 -> 7.3.1
Date: Sat, 05 Dec 2026 21:14:57 +0000
Message-ID: <598102.c7445483983@nixpkgs.nixlore.dev>
In-Reply-To: <598102@nixpkgs.nixlore.dev>
References: <598102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598102#issuecomment-7445483983
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, the test failure is because 8ca2a2cece6d47351c698f6d0e0909fa104fded5 switched the test from vm to container. My system was not set up for this.

Apparently this requires experimental nix features. Who thought that it was a good idea to roll this out across nixpkgs?
