From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 26 May 2026 22:37:45 +0000
Message-ID: <454333.rc3307265875@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc3307049590@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc3307049590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r3307265875
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix

I think other documents (like an SBOM) can express "This is software with purl X with patch Y applied", and the patch information doesn't need to be in the purl itself.
