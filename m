From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_tootik:_0.20.2_=E2=86=92_0.23.3?=
Date: Fri, 17 Jul 2026 10:08:44 +0000
Message-ID: <526042.c5001911062@nixpkgs.nixlore.dev>
In-Reply-To: <526042@nixpkgs.nixlore.dev>
References: <526042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526042#issuecomment-5001911062
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider adding a [`passthru.updateScript = nix-update-script {};`](https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates) if you want to automate the updates in the future and [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) to make sure the compiled binary is callable and works to a certain degree :)
Otherwise, LGTM
