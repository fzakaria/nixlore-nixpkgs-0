From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: set license
Date: Wed, 13 May 2026 11:29:13 +0000
Message-ID: <516986.c4440460766@nixpkgs.nixlore.dev>
In-Reply-To: <516986@nixpkgs.nixlore.dev>
References: <516986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516986#issuecomment-4440460766
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to either look harder to find a license for the package or replace the usage of it in the `gitlab` package with another tool. Looks like its only used to replace some strings in the code:

https://github.com/NixOS/nixpkgs/blob/da5ad661ba4e5ef59ba743f0d112cbc30e474f32/pkgs/by-name/gi/gitlab/package.nix#L398-L401
