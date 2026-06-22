From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.clock-weather-card: 2.9.2 -> 2.9.3
Date: Mon, 22 Jun 2026 18:28:34 +0000
Message-ID: <528051.rc3454565203@nixpkgs.nixlore.dev>
In-Reply-To: <528051.rc3453277075@nixpkgs.nixlore.dev>
References: <528051@nixpkgs.nixlore.dev> <528051.rc3453277075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528051#discussion_r3454565203
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch b/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch
> @@ -0,0 +1,18 @@
> [...]
> +
> +--- a/src/zip.rs
> ++++ b/src/zip.rs
> +@@ -137,6 +137,7 @@
> +                         },
> +                         Some(
> +                             mode as u16 & 0o755
> ++                                | 0o200

Can I open a MR without creating an account over there? Or do you accept MRs via email?
