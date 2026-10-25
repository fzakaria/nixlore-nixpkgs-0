From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: minor cleanup
Date: Sun, 25 Oct 2026 14:33:38 +0000
Message-ID: <578328.rc4371187411@nixpkgs.nixlore.dev>
In-Reply-To: <578328.patch.0cc783d1c10c@nixpkgs.nixlore.dev>
References: <578328@nixpkgs.nixlore.dev> <578328.patch.0cc783d1c10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578328#discussion_r4371187411
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix

If you remove the empty `patches = [];` you need to remove or modify this line, I think.
