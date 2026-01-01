From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: document why it is not packaged from source
Date: Thu, 01 Jan 2026 20:34:54 +0000
Message-ID: <476017.rc2656596077@nixpkgs.nixlore.dev>
In-Reply-To: <476017.rc2656594731@nixpkgs.nixlore.dev>
References: <476017@nixpkgs.nixlore.dev> <476017.rc2656594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476017#discussion_r2656596077
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -1,3 +1,4 @@
> +# dbeaver cannot be packaged from source, see https://github.com/NixOS/nixpkgs/pull/311888

> to solve this I imagine it's possible to create an update script that fetches the latest dependencies and writes them to a json file

I think this is basically the mvn2nix project
