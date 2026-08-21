From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmtn: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 10:50:03 +0000
Message-ID: <552756.rc3829592269@nixpkgs.nixlore.dev>
In-Reply-To: <552756.rc3816182617@nixpkgs.nixlore.dev>
References: <552756@nixpkgs.nixlore.dev> <552756.rc3816182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552756#discussion_r3829592269
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchmtn/default.nix b/pkgs/build-support/fetchmtn/default.nix

Good catch, adapted the builder to treat this as an actual array.
