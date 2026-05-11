From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prettier: fix and update to 3.8.3
Date: Mon, 11 May 2026 05:24:00 +0000
Message-ID: <518919.rc3216514406@nixpkgs.nixlore.dev>
In-Reply-To: <518919.patch.e6486b9b6cdd@nixpkgs.nixlore.dev>
References: <518919@nixpkgs.nixlore.dev> <518919.patch.e6486b9b6cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518919#discussion_r3216514406
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
> @@ -0,0 +1,66 @@
> +--- /dev/null	2026-05-11 13:04:22
> ++++ ./pnpm-lock.yaml	2026-05-11 12:52:25
> +@@ -0,0 +1,63 @@
> ++lockfileVersion: '9.0'
> ++
> ++settings:
> ++  autoInstallPeers: true

[This](https://pnpm.io/next/settings#autoinstallpeers) looks like it shouldn't be here - we should be specifying all the relevant dependencies.
