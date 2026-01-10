From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Sat, 10 Jan 2026 10:24:19 +0000
Message-ID: <478196.rc2678530213@nixpkgs.nixlore.dev>
In-Reply-To: <478196.patch.580b8ad7bfa2@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev> <478196.patch.580b8ad7bfa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#discussion_r2678530213
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix

Now that the package properly includes the executable, it should set `meta.mainProgram` - see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
