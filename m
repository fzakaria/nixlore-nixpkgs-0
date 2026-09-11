From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 11 Sep 2026 12:02:09 +0000
Message-ID: <544033.rc3988918273@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc3986402583@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc3986402583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3988918273
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix

OK so the LLM is wrong, but so is our Julia packaging. Maybe instead of trying to hack around this here we should make Julia build with system libraries properly, something it apparently _can_ do and our package just doesn't.
