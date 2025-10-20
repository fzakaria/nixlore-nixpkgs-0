From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal-qt: fix build against Qt 6.9+
Date: Mon, 20 Oct 2025 04:09:49 +0000
Message-ID: <453621.c3420472260@nixpkgs.nixlore.dev>
In-Reply-To: <453621@nixpkgs.nixlore.dev>
References: <453621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453621#issuecomment-3420472260
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this package's platforms be linux instead of unix? It still fails on aarch64-darwin and since it's flatpak related not sure there's any need for it on non-linux.

e: raised #454277 for platform change
