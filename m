From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy-coder: init at 0.11.2
Date: Sat, 06 Dec 2025 16:24:20 +0000
Message-ID: <454499.c3620654904@nixpkgs.nixlore.dev>
In-Reply-To: <454499@nixpkgs.nixlore.dev>
References: <454499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454499#issuecomment-3620654904
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope you don't mind I pushed some improvements over your branch, the manual `installPhase` is unnecessary and I replaced it with `yarnInstallHook`, specifying `yarnBuildScript` is unnecessary as it already defaults to `build` and I added a wrapper as it is required to actually use `happy` :)
