From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add jq to PATH
Date: Thu, 31 Jul 2025 06:37:31 +0000
Message-ID: <429759.c3138731735@nixpkgs.nixlore.dev>
In-Reply-To: <429759@nixpkgs.nixlore.dev>
References: <429759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429759#issuecomment-3138731735
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about `pkgs.name.all`. Seems it's a list of all outputs, but each in their own packages. Should the `system.extraDependencies` change be dropped?
