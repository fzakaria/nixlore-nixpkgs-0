From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mrs-update-script: init at 1.0.0
Date: Sun, 19 Oct 2025 19:50:32 +0000
Message-ID: <445928.rc2443463596@nixpkgs.nixlore.dev>
In-Reply-To: <445928.patch.7f7c9755eb44@nixpkgs.nixlore.dev>
References: <445928@nixpkgs.nixlore.dev> <445928.patch.7f7c9755eb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445928#discussion_r2443463596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrs-update-script/package.nix b/pkgs/by-name/mr/mrs-update-script/package.nix

We don't need that as its own package. We can just use one python file with a nix-shell shebang.
