From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 07 Aug 2026 15:08:39 +0000
Message-ID: <432526.rc3736727976@nixpkgs.nixlore.dev>
In-Reply-To: <432526.r4883746051@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.r4883746051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r3736727976
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix

Does *not* need `__structuredAttrs` and `strictDeps` added but it would be good to add them here. Also possibly worth adding `separateDebugInfo`
