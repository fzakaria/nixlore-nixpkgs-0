From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.11.0 -> 4.12.0
Date: Fri, 07 Nov 2025 20:30:09 +0000
Message-ID: <440022.rc2505383161@nixpkgs.nixlore.dev>
In-Reply-To: <440022.patch.3b2289cfb617@nixpkgs.nixlore.dev>
References: <440022@nixpkgs.nixlore.dev> <440022.patch.3b2289cfb617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440022#discussion_r2505383161
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix

@mweinelt this is depending on `version`, I think it should have been updated to `sha256-3tbscRFryjCynIqh0OWec8CUjXTeIDxOGJkHTK2aIao=`.
Same for `testDataSrc` below
