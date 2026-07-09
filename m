From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Thu, 09 Jul 2026 17:45:29 +0000
Message-ID: <532447.rc3553657493@nixpkgs.nixlore.dev>
In-Reply-To: <532447.rc3552734933@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev> <532447.rc3552734933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447#discussion_r3553657493
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix

I think when this was originally created the installer used `desktop-release.q.us-east-1.amazonaws.com` but worth a different PR to align with whatever the latest URL is. I'll do that separately.
