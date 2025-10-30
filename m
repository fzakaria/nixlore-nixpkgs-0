From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.14 -> 1.7.15, mark as broken on darwin
Date: Thu, 30 Oct 2025 01:27:16 +0000
Message-ID: <456852.c3465772652@nixpkgs.nixlore.dev>
In-Reply-To: <456852@nixpkgs.nixlore.dev>
References: <456852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456852#issuecomment-3465772652
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas why ente-desktop is failing on darwin? @yuyuyureka @pinpox
 The error messages mention code signing, and x86 have magick deprecation warnings and cp: missing destination file operand.

aarch64-darwin Hydra logs: https://hydra.nixos.org/job/nixpkgs/trunk/ente-desktop.aarch64-darwin/all
x86_64-darwin Hydra logs: https://hydra.nixos.org/job/nixpkgs/trunk/ente-desktop.x86_64-darwin/all

It seems to be failing for a very long time, there are no logs with latest build.
https://hydra.nixos.org/job/nixpkgs/trunk/ente-desktop.aarch64-darwin/latest
https://hydra.nixos.org/job/nixpkgs/trunk/ente-desktop.x86_64-darwin/latest

I am considering marking as broken on darwin. I'd rather not delay the update and fix it in a separate PR, unless someone else have any sugestions to fix it in this PR.
