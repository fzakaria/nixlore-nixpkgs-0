From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: patch to allow nixpkgs-update
Date: Wed, 23 Sep 2026 23:04:46 +0000
Message-ID: <554527.rc4088172740@nixpkgs.nixlore.dev>
In-Reply-To: <554527.rc4088148961@nixpkgs.nixlore.dev>
References: <554527@nixpkgs.nixlore.dev> <554527.rc4088148961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554527#discussion_r4088172740
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix

Not sure why the diff is weird, but only the `passthru` was added after the runScript.
