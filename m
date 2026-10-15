From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 15 Oct 2026 16:02:00 +0000
Message-ID: <557198.rc4285324014@nixpkgs.nixlore.dev>
In-Reply-To: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4285324014
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

```suggestion

  passthru.updateScript = ./update.sh;

```
So the bot can also update this package.
