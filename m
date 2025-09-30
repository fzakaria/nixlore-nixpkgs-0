From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakefmt: 0.11.0 -> 0.11.2
Date: Tue, 30 Sep 2025 11:53:49 +0000
Message-ID: <446248.rc2391111843@nixpkgs.nixlore.dev>
In-Reply-To: <446248.patch.d026e4d7fb79@nixpkgs.nixlore.dev>
References: <446248@nixpkgs.nixlore.dev> <446248.patch.d026e4d7fb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446248#discussion_r2391111843
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
> @@ -27,7 +27,10 @@ python3.pkgs.buildPythonApplication rec {
>      toml

Is this still necessary?

https://github.com/snakemake/snakefmt/commit/2f8e69361c5487534b1be201c8e1e507b56c8210#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711L20
