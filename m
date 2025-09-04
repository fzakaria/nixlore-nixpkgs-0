From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 13:12:47 +0000
Message-ID: <437197.rc2322103478@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2322065876@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2322065876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322103478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Well, yes. We certainly agree on that - I mean that's how @jopejoe1 started with this: Additionally mentioning `emacsPackages` in packages-config.nix is exactly such a thing that we wanted to get rid of.

I wouldn't say this is necessarily wrong with our infra, though. This is mostly how `nix-env` works. But yeah, I have been thinking about how to find a better solution to all of these in general. Just haven't found something, yet :)
