From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions: build manual extensions against the pinned package set
Date: Thu, 10 Dec 2026 19:27:49 +0000
Message-ID: <597605.rc4877946715@nixpkgs.nixlore.dev>
In-Reply-To: <597605.patch.5eadef1c16fa@nixpkgs.nixlore.dev>
References: <597605@nixpkgs.nixlore.dev> <597605.patch.5eadef1c16fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597605#discussion_r4877946715
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix

I guess this should be `py.pkgs.buildPythonPackage` too, right?
