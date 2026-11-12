From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Thu, 12 Nov 2026 13:20:11 +0000
Message-ID: <577887.rc4550954351@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc4550938064@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc4550938064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4550954351
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix

that seems like info we're passing in here, meaning we already knew that, but we might want to ensure this is exposed thru the module system already as well (even prior to having to call this)
