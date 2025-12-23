From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: rename to rita-legacy, update src attribute
Date: Tue, 23 Dec 2025 02:52:48 +0000
Message-ID: <472209.rc2641770265@nixpkgs.nixlore.dev>
In-Reply-To: <472209.patch.92610c8086d9@nixpkgs.nixlore.dev>
References: <472209@nixpkgs.nixlore.dev> <472209.patch.92610c8086d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472209#discussion_r2641770265
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rita-legacy/package.nix b/pkgs/by-name/ri/rita-legacy/package.nix

Please don't rename package unless upstream really changed the name completely. When you rename it, you have to add an entry in `aliases.nix`. Usually if you want to take the old name, it would take more than 1 year.
