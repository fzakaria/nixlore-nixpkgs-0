From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.2.5
Date: Thu, 11 Dec 2025 07:17:48 +0000
Message-ID: <469647.rc2609459084@nixpkgs.nixlore.dev>
In-Reply-To: <469647.rc2608912356@nixpkgs.nixlore.dev>
References: <469647@nixpkgs.nixlore.dev> <469647.rc2608912356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469647#discussion_r2609459084
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix

There isn't a specific version subcommand;
but just invoking the binary emits a help text starting with a version line.

I configured the versionCheckHook accordingly in 8fc87e66cf56e6ddf1cb62849bbe44ebdf358d2b.
