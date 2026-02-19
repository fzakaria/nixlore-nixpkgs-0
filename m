From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Thu, 19 Feb 2026 14:05:11 +0000
Message-ID: <492100.c3927516077@nixpkgs.nixlore.dev>
In-Reply-To: <492100@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#issuecomment-3927516077
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would need some adjustments for GitHub CI in at least the following locations (maybe missing some)

`https://github.com/NixOS/nixpkgs/blob/09ac1a4dd614f93d8588def74847f810cc9b329c/ci/eval/outpaths.nix#L28`
`https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/packages-config.nix`
`https://github.com/NixOS/nixpkgs/blob/09ac1a4dd614f93d8588def74847f810cc9b329c/pkgs/top-level/release.nix#L39`
