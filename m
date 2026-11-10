From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miro: 0.10.1 -> 0.12.0
Date: Tue, 10 Nov 2026 04:39:09 +0000
Message-ID: <582667.rc4521184846@nixpkgs.nixlore.dev>
In-Reply-To: <582667.patch.8de86524fb7b@nixpkgs.nixlore.dev>
References: <582667@nixpkgs.nixlore.dev> <582667.patch.8de86524fb7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582667#discussion_r4521184846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
> @@ -18,21 +18,23 @@
>    libarchive,
>    brotli,
>    versionCheckHook,
> +  gtk3,

I would use a let binding for gtk.
