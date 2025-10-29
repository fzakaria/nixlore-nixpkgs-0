From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Wed, 29 Oct 2025 11:44:50 +0000
Message-ID: <449896.c3461099649@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3461099649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question which maybe was asked before (excuse me for not reading through the whole thread etc.): Have we considered keeping the `pkgs/development/python-modules/${module}/default.nix` schema also for the automatically defined attributes? Meaning, instead of using a new directory like `pkgs/development/python-modules/by-name/`, just read what's in `pkgs/development/python-modules` and define the attributes according to the `default.nix` files within. This would make the amount of merge conflicts much smaller and keep things simpler right?
