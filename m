From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Thu, 08 Oct 2026 09:47:19 +0000
Message-ID: <571498.rc4217406158@nixpkgs.nixlore.dev>
In-Reply-To: <571498.patch.7191cc1b2c36@nixpkgs.nixlore.dev>
References: <571498@nixpkgs.nixlore.dev> <571498.patch.7191cc1b2c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498#discussion_r4217406158
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix

If its only the cli.js now I think it should be fine to just put it into lib without the node modules folder structure.
