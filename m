From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workmux: init at 0.1.184
Date: Thu, 23 Apr 2026 02:41:43 +0000
Message-ID: <511317.rc3128023323@nixpkgs.nixlore.dev>
In-Reply-To: <511317.patch.5f304eaa0ebb@nixpkgs.nixlore.dev>
References: <511317@nixpkgs.nixlore.dev> <511317.patch.5f304eaa0ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511317#discussion_r3128023323
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix

you could replace this with `writableTmpDirAsHomeHook`
