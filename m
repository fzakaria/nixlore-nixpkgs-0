From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: 2026.9.1 -> 2026.9.2
Date: Wed, 11 Nov 2026 20:22:30 +0000
Message-ID: <586883.rc4542877030@nixpkgs.nixlore.dev>
In-Reply-To: <586883.rc4542803347@nixpkgs.nixlore.dev>
References: <586883@nixpkgs.nixlore.dev> <586883.rc4542803347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586883#discussion_r4542877030
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -6,6 +6,7 @@
>    lib,
>    writeShellScript,
>    fetchFromGitHub,
> +  fetchpatch,

Argh, leftover from one of my fix attempts
