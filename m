From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: handle files from nix store epoch+1
Date: Mon, 23 Mar 2026 14:59:56 +0000
Message-ID: <498890.rc2975617102@nixpkgs.nixlore.dev>
In-Reply-To: <498890.rc2972330135@nixpkgs.nixlore.dev>
References: <498890@nixpkgs.nixlore.dev> <498890.rc2972330135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498890#discussion_r2975617102
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix

i do think the patch is more fragile than the sed i had before, at the cost of legibility.
