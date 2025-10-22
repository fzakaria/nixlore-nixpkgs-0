From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: fix CVE-2025-62518
Date: Wed, 22 Oct 2025 03:27:27 +0000
Message-ID: <454422.rc2450314486@nixpkgs.nixlore.dev>
In-Reply-To: <454422.rc2450260284@nixpkgs.nixlore.dev>
References: <454422@nixpkgs.nixlore.dev> <454422.rc2450260284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454422#discussion_r2450314486
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/CVE-2025-62518.patch b/pkgs/by-name/uv/uv/CVE-2025-62518.patch
> @@ -0,0 +1,106 @@
> [...]
> +  "filetime",
> +  "futures-core",
> +@@ -761,7 +761,7 @@
> + checksum = "117725a109d387c937a1533ce01b450cbde6b88abceea8473c4d7a85853cda3c"
> + dependencies = [
> +  "lazy_static",
> +- "windows-sys 0.48.0",
> ++ "windows-sys 0.59.0",

It's because I used `cargo update astral-tokio-tar` but I can certainly try to update only `astral-tokio-tar`.
