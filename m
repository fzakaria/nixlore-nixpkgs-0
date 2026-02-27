From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unittcms: init at 1.0.0-beta.27
Date: Fri, 27 Feb 2026 08:59:14 +0000
Message-ID: <494637.c3971656348@nixpkgs.nixlore.dev>
In-Reply-To: <494637@nixpkgs.nixlore.dev>
References: <494637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494637#issuecomment-3971656348
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code was initially modeled like [`pingvin-share`](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/servers/web-apps/pingvin-share/default.nix) with 2 packages in an attr. However, since CI rejected it, I'll see if I can refactor it into 1 package. I have already found some other example.
