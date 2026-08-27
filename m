From: "ErmitaVulpe" <ErmitaVulpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Thu, 27 Aug 2026 12:01:08 +0000
Message-ID: <488785.rc3871486461@nixpkgs.nixlore.dev>
In-Reply-To: <488785.rc3871442310@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.rc3871442310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3871486461
X-GitHub-Login: ErmitaVulpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix

The name of the executable got changed somewhere along the way from `surge` to `Surge`. This checks that the symlink from the `Surge` bin does work
