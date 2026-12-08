From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxypin: 1.2.6 -> 1.4.0
Date: Tue, 08 Dec 2026 10:29:47 +0000
Message-ID: <587045.rc4839355237@nixpkgs.nixlore.dev>
In-Reply-To: <587045.rc4816942383@nixpkgs.nixlore.dev>
References: <587045@nixpkgs.nixlore.dev> <587045.rc4816942383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587045#discussion_r4839355237
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxypin/git-hashes.json b/pkgs/by-name/pr/proxypin/git-hashes.json
> @@ -1,4 +1 @@
> -{
> -  "desktop_multi_window": "sha256-Tbl0DOxW1F8V2Kj34gcNRbBqr5t9Iq74qCT26deqFdQ=",
> -  "flutter_code_editor": "sha256-B9aJh6e6iLBZAcacucsT9szWWBwWVBBPDhbKQfnxc6I="
> -}
> +{}

Sorry for not making that clear. This is documented at [https://github.com/NixOS/nixpkgs/blob/9aa2ed1cc2cd64eb23d046ac943f5fa9c95ac1ea/doc/languages-frameworks/dart.section.md?plain=1#L26](https://github.com/NixOS/nixpkgs/blob/9aa2ed1cc2cd64eb23d046ac943f5fa9c95ac1ea/doc/languages-frameworks/dart.section.md?plain=1#L26). For `proxypin`, it was needed in 1.2.6, though no longer needed in 1.4.0. I could remove the file, but if a future version needs `gitHashes` again, the update script wouldn't work (it doesn't seem to `git add` this file), so I kept it.
