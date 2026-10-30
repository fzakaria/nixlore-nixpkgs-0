From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail: unvendor system libs
Date: Fri, 30 Oct 2026 05:18:09 +0000
Message-ID: <571131.rc4420671159@nixpkgs.nixlore.dev>
In-Reply-To: <571131.patch.4a7dd73fbbdd@nixpkgs.nixlore.dev>
References: <571131@nixpkgs.nixlore.dev> <571131.patch.4a7dd73fbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571131#discussion_r4420671159
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix

I do not see libgit2 in the cargo lock file, and ldd did not show it linked in the final binary. I do not believe it to be necessary. 

When making this change, please also add liblzma & zlib as they can also be found via pkg-config, but cannot be forced (yet).
