From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yfklog: init at 0.7.0
Date: Tue, 09 Jun 2026 20:01:56 +0000
Message-ID: <529899.rc3383491073@nixpkgs.nixlore.dev>
In-Reply-To: <529899.patch.53fbbec10942@nixpkgs.nixlore.dev>
References: <529899@nixpkgs.nixlore.dev> <529899.patch.53fbbec10942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529899#discussion_r3383491073
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yf/yfklog/package.nix b/pkgs/by-name/yf/yfklog/package.nix

Please use `makeBinaryWrapper`, it is preferred these days due to Darwin shenanigans.
