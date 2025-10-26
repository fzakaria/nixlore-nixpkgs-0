From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: fix build issue related to cmake 4
Date: Sun, 26 Oct 2025 23:58:39 +0000
Message-ID: <453567.rc2464178084@nixpkgs.nixlore.dev>
In-Reply-To: <453567.patch.e1afd1e79d21@nixpkgs.nixlore.dev>
References: <453567@nixpkgs.nixlore.dev> <453567.patch.e1afd1e79d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453567#discussion_r2464178084
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -23,7 +23,6 @@
>    wxGTK32,
>    withUCD ? true,
>    libuchardet,
> -

Why remove the blank lines?
