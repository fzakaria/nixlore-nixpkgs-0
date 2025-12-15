From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Mon, 15 Dec 2025 01:54:47 +0000
Message-ID: <470088.rc2617725522@nixpkgs.nixlore.dev>
In-Reply-To: <470088.rc2617472817@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev> <470088.rc2617472817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#discussion_r2617725522
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1005,3 +1005,24 @@ fetchtorrent {
>  
>  - `config`: When using `transmission` as the `backend`, a json configuration can
>    be supplied to transmission. Refer to the [upstream documentation](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md) for information on how to configure.
> +
> +## `fetchItchIo` {#fetchitchio}
> +
> +`fetchItchIo` is a fetcher for downloading game assets from [itch.io](https://itch.io/). It requires an `upload` argument, which is the numerical ID of the asset to download, and a `hash` argument for the expected hash of the downloaded file. For this fetcher to work, the environment variable `NIXPKGS_ITCHIO_API_KEY` must be set, and it must belong to an account that has bought the asset to be downloaded if the asset is behind a paywall. Optionally, a `gameUrl` argument can be provided for a better error message when the API key is not provided.

The way to obtain the upload ID is documented in the next paragraph.
