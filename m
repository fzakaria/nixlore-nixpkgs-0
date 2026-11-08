From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owmods-{cli, gui}: Use system aws-lc
Date: Sun, 08 Nov 2026 19:53:31 +0000
Message-ID: <585063.rc4507576777@nixpkgs.nixlore.dev>
In-Reply-To: <585063.patch.1c76d7188185@nixpkgs.nixlore.dev>
References: <585063@nixpkgs.nixlore.dev> <585063.patch.1c76d7188185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585063#discussion_r4507576777
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owmods-cli/package.nix b/pkgs/by-name/ow/owmods-cli/package.nix

```suggestion

```
doesn't look like the openssl is used anymore (switched in favor of rustls+aws-lc?), so that one can be removed from here + at the top.
