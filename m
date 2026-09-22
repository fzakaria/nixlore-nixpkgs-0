From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Tue, 22 Sep 2026 06:21:57 +0000
Message-ID: <470158.rc4068942576@nixpkgs.nixlore.dev>
In-Reply-To: <470158.patch.7dfe637dbbef@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev> <470158.patch.7dfe637dbbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#discussion_r4068942576
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix

I think this will cause double-wrapping since you also include wrapGAppsHook3
