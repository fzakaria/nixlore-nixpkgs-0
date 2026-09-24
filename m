From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.23.4 -> 0.25.0
Date: Thu, 24 Sep 2026 09:40:14 +0000
Message-ID: <566371.rc4092125740@nixpkgs.nixlore.dev>
In-Reply-To: <566371.rc4092032521@nixpkgs.nixlore.dev>
References: <566371@nixpkgs.nixlore.dev> <566371.rc4092032521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566371#discussion_r4092125740
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix

There are two other behaviors provided by `buildNpmPackage` that I'm not sure we need to preserve here: `nodejs.python` in `nativeBuildInputs` and `dontStrip = true`.

Do we need to add either of these back?
