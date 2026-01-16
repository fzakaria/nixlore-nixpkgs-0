From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_godot3_3.6_=E2=86=92_3.6.2?=
Date: Fri, 16 Jan 2026 19:29:07 +0000
Message-ID: <469673.c3761486961@nixpkgs.nixlore.dev>
In-Reply-To: <469673@nixpkgs.nixlore.dev>
References: <469673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469673#issuecomment-3761486961
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from `release-2511` to `nixpkgs-weekly` and started getting `godot3` build errors.  Looks like this is necessary to fix the build, which is currently failing on `gcc@14`:

https://hydra.nixos.org/build/318394370
