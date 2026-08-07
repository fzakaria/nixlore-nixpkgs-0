From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Fri, 07 Aug 2026 07:09:04 +0000
Message-ID: <549608.rc3734055984@nixpkgs.nixlore.dev>
In-Reply-To: <549608.rc3729721059@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev> <549608.rc3729721059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608#discussion_r3734055984
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix

I've tried removing it from the dependencies but it didn't build anymore. I'm not familiar enough with Python and so I would rather leave as it is for now.
