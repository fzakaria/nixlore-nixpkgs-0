From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages.meta: clean up
Date: Tue, 14 Oct 2025 16:06:27 +0000
Message-ID: <451987.rc2429718323@nixpkgs.nixlore.dev>
In-Reply-To: <451987.patch.efabf4ba678e@nixpkgs.nixlore.dev>
References: <451987@nixpkgs.nixlore.dev> <451987.patch.efabf4ba678e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451987#discussion_r2429718323
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-tests/default.nix b/pkgs/development/rocm-modules/6/rocm-tests/default.nix

I'm not sure if what I'm doing here is a good idea / there might be a better approach and I shouldn't add anything here.

I was sometimes using the existing meta.rocm-all symlinkJoin to kick off builds without waiting for slow nixpkgs eval diffs.
