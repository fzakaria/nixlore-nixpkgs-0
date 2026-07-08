From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Wed, 08 Jul 2026 08:17:46 +0000
Message-ID: <519015.rc3542331441@nixpkgs.nixlore.dev>
In-Reply-To: <519015.rc3541612013@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.rc3541612013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3542331441
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/modular-services-bundled.nix b/pkgs/top-level/modular-services-bundled.nix

could you expand on what you meant here by specifying 'this'?

on wrapping `_class`, i wonder if it might not just be desirable to teach people the value of setting `_class` explicitly, rather than shoving it away such that people would be even less likely to become familiar with it (it isn't actually required).
