From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Wed, 26 Nov 2025 08:00:09 +0000
Message-ID: <463568.rc2563818793@nixpkgs.nixlore.dev>
In-Reply-To: <463568@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568#discussion_r2563818793
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -16,7 +16,7 @@
> 
> -- Create the first release note entry in this section!
> +- `programs.nano` now has a `defaultEditor` option enabled when nano itself is enabled, replacing the previous behavior where `EDITOR` was always set to `nano` unconditionally. For users who set a different editor as default, this will result in an evaluation error indicating a conflict with your chosen default editor. If you want to keep using Nano without making it the default editor, please set `programs.nano.defaultEditor` to `false`.

the paragraph however is a bit misleading, i personally read it as "new setting will break for everyone" instead of intended "new setting will break for everyone who enables another editor as default without disabling Nano"
