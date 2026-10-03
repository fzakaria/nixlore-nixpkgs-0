From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sat, 03 Oct 2026 20:15:19 +0000
Message-ID: <551713.rc4174682355@nixpkgs.nixlore.dev>
In-Reply-To: <551713.patch.782f778de53d@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev> <551713.patch.782f778de53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4174682355
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
> @@ -0,0 +1,113 @@
> +# Electron rewrites bundled plugin manifests, so they need a writable copy.

This launcher/wrapper is the most complex I've seen in nixpkgs. Is it really necessary to implement e.g. our own concurrency control and garbage collection? Could something simpler suffice?
