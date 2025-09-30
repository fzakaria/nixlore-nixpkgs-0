From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 15:58:48 +0000
Message-ID: <447402.rc2392119145@nixpkgs.nixlore.dev>
In-Reply-To: <447402.patch.6177c4ad724f@nixpkgs.nixlore.dev>
References: <447402@nixpkgs.nixlore.dev> <447402.patch.6177c4ad724f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447402#discussion_r2392119145
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -769,7 +769,7 @@ in
>      importTOML :: path -> any
>      ```
>    */
> -  importTOML = path: builtins.fromTOML (builtins.readFile path);
> +  importTOML = path: fromTOML (builtins.readFile path);

The fact that this function is top-level and `fromJSON` isn't blows my mind.
