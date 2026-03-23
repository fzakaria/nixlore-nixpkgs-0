From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: handle files from nix store epoch+1
Date: Mon, 23 Mar 2026 15:18:32 +0000
Message-ID: <498890.rc2975732551@nixpkgs.nixlore.dev>
In-Reply-To: <498890.rc2972330135@nixpkgs.nixlore.dev>
References: <498890@nixpkgs.nixlore.dev> <498890.rc2972330135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498890#discussion_r2975732551
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix

You mean it would fail to apply automatically for next update? I had the same issue with sed vs patches. I ended up doing it the sed way. Let's switch to that if in the future the patch fails to apply.
