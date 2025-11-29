From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: alphabetize
Date: Sat, 29 Nov 2025 01:01:16 +0000
Message-ID: <466043.rc2572699057@nixpkgs.nixlore.dev>
In-Reply-To: <466043.patch.3307380e6c0e@nixpkgs.nixlore.dev>
References: <466043@nixpkgs.nixlore.dev> <466043.patch.3307380e6c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466043#discussion_r2572699057
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -166,179 +123,214 @@
> [...]
> +
> +- `python3Packages.pyheif` has been dropped due to lack of upstream maintenance and breakage. Use `python3Packages.pillow-heif` instead.
>  
>  - `python3Packages.pyocr` no longer supports `cuneiform` on Linux by default. It is still possible to enable it using `withCuneiformSupport` override.
>  
> -- `telegram-desktop` packages now uses `Telegram` for its binary. The previous name was `telegram-desktop`. This is due to [an upstream decision](https://github.com/telegramdesktop/tdesktop/commit/56ff5808a3d766f892bc3c3305afb106b629ef6f) to make the name consistent with other platforms.
> +- `qt5.full` and `qt6.full` aliases have been removed. Their use has always been discouraged, and downstream projects should use `qtN.env` with the right set of packages.
> +  See [release note for v9.0.0](https://github.com/deedy5/ddgs/releases/tag/v9.0.0)

Haven't checked the full diff (to be precise only these two lines). But it seems to me that at least here two changes have been intertwined.
