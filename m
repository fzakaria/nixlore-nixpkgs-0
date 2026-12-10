From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmutils: enable strictDeps, structuredAttrs, modernize
Date: Thu, 10 Dec 2026 10:38:09 +0000
Message-ID: <600077.rc4870968270@nixpkgs.nixlore.dev>
In-Reply-To: <600077.rc4870686591@nixpkgs.nixlore.dev>
References: <600077@nixpkgs.nixlore.dev> <600077.rc4870686591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600077#discussion_r4870968270
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmutils/package.nix b/pkgs/by-name/pm/pmutils/package.nix
> @@ -36,20 +38,26 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "02qc6zaf7ams6qcc470fwb6jvr4abv3lrlx16clqpn36501rkn4f";

Checked the hash myself as well and applied the change.
