From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Sat, 03 Jan 2026 16:42:03 +0000
Message-ID: <476593.rc2659018507@nixpkgs.nixlore.dev>
In-Reply-To: <476593@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2659018507
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cygwin/default.nix b/nixos/maintainers/scripts/cygwin/default.nix
> @@ -0,0 +1,33 @@
> +{

`maintainers/scripts` doesn't feel like the right place for this, but the other things in here (e.g. ec2 images) are the most similar things I could find
