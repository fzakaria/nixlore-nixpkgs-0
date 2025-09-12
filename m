From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio-plugins: inherit platforms from obs-studio.meta
Date: Fri, 12 Sep 2025 08:46:31 +0000
Message-ID: <441672.rc2343481560@nixpkgs.nixlore.dev>
In-Reply-To: <441672.patch.5a2d3d44dfa8@nixpkgs.nixlore.dev>
References: <441672@nixpkgs.nixlore.dev> <441672.patch.5a2d3d44dfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441672#discussion_r2343481560
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix

I'm not able to test this right now but if I remember correctly, not having the `version` variable did not link the lib correctly and threw a file does not exist error. I see you tested this on aarch64 platform so maybe there is a difference here (I really don't see why though). Also maybe I'm just not remembering correctly and this is indeed not needed :)
