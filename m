From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Wed, 27 Aug 2025 10:25:05 +0000
Message-ID: <435753.rc2303517420@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293740135@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293740135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2303517420
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs b/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs
> @@ -0,0 +1,382 @@
> [...]
> +use std::io::SeekFrom;
> +use std::io::{stdout, Write};
> +use std::os::unix::ffi::OsStrExt;
> +use std::os::unix::fs::symlink;
> +use std::path::{Component, Path, PathBuf};
> +use uuid::{uuid, Uuid};
> +
> +const VENTOY_UUID: Uuid = uuid!("20207777772e76656e746f792e6e6574");

..... I probably should have realized that :P Thank you.
