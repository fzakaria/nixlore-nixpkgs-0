From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail: unvendor system libs
Date: Fri, 30 Oct 2026 06:20:59 +0000
Message-ID: <571131.rc4420982354@nixpkgs.nixlore.dev>
In-Reply-To: <571131.rc4420671159@nixpkgs.nixlore.dev>
References: <571131@nixpkgs.nixlore.dev> <571131.rc4420671159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571131#discussion_r4420982354
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix

Ok I'm confused because the lock file does not have it, and it is not used in the final binary, but it is in the build log. I guess the linker removes it or something?
