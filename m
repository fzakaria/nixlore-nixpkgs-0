From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinny-desktop: use old libsoup2
Date: Mon, 11 Aug 2025 03:45:28 +0000
Message-ID: <431935.c3173189851@nixpkgs.nixlore.dev>
In-Reply-To: <431935@nixpkgs.nixlore.dev>
References: <431935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431935#issuecomment-3173189851
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did [#429473](https://github.com/NixOS/nixpkgs/pull/429473) fix this?

No, cinny-desktop still depends on cargo-tauri_1 which has the insecure libsoup_2_4.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/cargo-tauri_1/package.nix#L44
