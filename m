From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x16-emulator, x16-rom: disable nixpkgs-update
Date: Wed, 04 Feb 2026 03:54:28 +0000
Message-ID: <486757.c3845099593@nixpkgs.nixlore.dev>
In-Reply-To: <486757@nixpkgs.nixlore.dev>
References: <486757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486757#issuecomment-3845099593
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be better if different packages support synchronized updates but for now this would do

There are various ways to do this, e.g. [buildbot](https://github.com/NixOS/nixpkgs/blob/64c8e2798f9a0171e98e8ad349a71ebd511fb98b/pkgs/development/tools/continuous-integration/buildbot/update.sh), [pulumi](https://github.com/NixOS/nixpkgs/blob/46c4feda31da2310464e348d0a29b15746e34b5a/pkgs/by-name/pu/pulumi/package.nix#L144)
