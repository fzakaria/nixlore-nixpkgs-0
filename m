From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Thu, 04 Dec 2025 05:50:31 +0000
Message-ID: <462319.rc2587665884@nixpkgs.nixlore.dev>
In-Reply-To: <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2587665884
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix

You can actually prevent the problem of too many rebuilds on each change by using bootstrapTools for the builder, as I did here: https://github.com/NixOS/nixpkgs/pull/411981/files#diff-d762697454f1be50b0e3ba17fe71962baef159923f79b79e2471b0060408fa08
