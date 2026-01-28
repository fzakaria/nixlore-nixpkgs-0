From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.picom: use libconfig to generate the config
Date: Wed, 28 Jan 2026 11:25:02 +0000
Message-ID: <480156.c3810732898@nixpkgs.nixlore.dev>
In-Reply-To: <480156@nixpkgs.nixlore.dev>
References: <480156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480156#issuecomment-3810732898
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's one problem tho: lists are now enclosed in `()` instead of `[]`, which breaks some parameters (such as `shadow-exclude`). but that's a `formats.libconfig` issue
