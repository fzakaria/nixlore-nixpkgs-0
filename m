From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox_decrypt: 1.1.1 -> 1.1.2
Date: Mon, 02 Feb 2026 13:11:47 +0000
Message-ID: <486232.rc2754267866@nixpkgs.nixlore.dev>
In-Reply-To: <486232.patch.d74077cc65e5@nixpkgs.nixlore.dev>
References: <486232@nixpkgs.nixlore.dev> <486232.patch.d74077cc65e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486232#discussion_r2754267866
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix

```suggestion
    mainProgram = "firefox-decrypt";
```
May need this adjustment as the program was renamed to be compatible with `uvx` and `pipx` execution. See https://github.com/unode/firefox_decrypt/commit/a7e705a96101a9a96c4617a368cb3822e5ee36c6
