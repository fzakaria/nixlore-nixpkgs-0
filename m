From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furmark: 2.3.0.0 -> 2.10.2
Date: Thu, 14 May 2026 20:25:28 +0000
Message-ID: <518580.rc3244076357@nixpkgs.nixlore.dev>
In-Reply-To: <518580.patch.5d6fde1c8f57@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev> <518580.patch.5d6fde1c8f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580#discussion_r3244076357
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix

> what is the commit naming convention when updating different architectures to different versions?

There isn't, but in this case, I would separate updates in different commits and name them `furmark(x86_64-linux): 2.3.0.0 -> 2.10.2`
