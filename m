From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Mon, 04 May 2026 17:03:59 +0000
Message-ID: <496960.rc3183147759@nixpkgs.nixlore.dev>
In-Reply-To: <496960.rc3172778276@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev> <496960.rc3172778276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#discussion_r3183147759
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix

I take it back I found the [original issue](https://github.com/NixOS/nixpkgs/issues/350913#issue-2611168310), which is related to `nimsuggest` zombie processes...I don't think this specific to `nixos` and I don't think it rises to the level of "broken" so much (folks are welcome to fix it there or switch to nim-lang/langserver if it is still happening.)
