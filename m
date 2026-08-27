From: "ErmitaVulpe" <ErmitaVulpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Thu, 27 Aug 2026 13:52:39 +0000
Message-ID: <488785.rc3872364891@nixpkgs.nixlore.dev>
In-Reply-To: <488785.rc3872136542@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.rc3872136542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3872364891
X-GitHub-Login: ErmitaVulpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix

Added the optional string, and also made it so the actual executable is `surge` and the symlink is `Surge` to better fit `meta.mainProgram` and usage examples in their readme
