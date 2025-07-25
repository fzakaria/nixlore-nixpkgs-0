From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.9.5 -> 0.10.3
Date: Fri, 25 Jul 2025 00:14:49 +0000
Message-ID: <427061.c3115385057@nixpkgs.nixlore.dev>
In-Reply-To: <427061@nixpkgs.nixlore.dev>
References: <427061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427061#issuecomment-3115385057
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know of a way I can get the build script for the `theseus` crate (`packages/app-lib`) in the package's source to use the bash function called `gradle` in Gradle's `setup-hook.sh`? That's what I'm struggling with at the moment ^^'

https://github.com/modrinth/code/blob/6db1d66591da292bdde0273544fbe971a1e7a37a/packages/app-lib/build.rs#L41-L51

https://github.com/NixOS/nixpkgs/blob/5a61dd8b20df4206a7c58c985fec9214f1621702/pkgs/development/tools/build-managers/gradle/setup-hook.sh#L31-L35
