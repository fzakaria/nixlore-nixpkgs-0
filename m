From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 12:06:27 +0000
Message-ID: <433364.rc2273209942@nixpkgs.nixlore.dev>
In-Reply-To: <433364.rc2273126154@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.rc2273126154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273209942
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix

Use `package.nix`. The `by-name` system will automatically call files named `package.nix` inside the `pkgs/by-name` directory with the attributes from `pkgs`. This is why you should not rely on AI for working on Nixpkgs.
