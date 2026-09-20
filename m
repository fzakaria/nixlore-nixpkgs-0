From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sun, 20 Sep 2026 19:51:36 +0000
Message-ID: <524417.rc4057912912@nixpkgs.nixlore.dev>
In-Reply-To: <524417.rc4057008598@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev> <524417.rc4057008598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#discussion_r4057912912
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix

Hmm. Probably the second option, I don't think touching all those extension files is a good idea and the second option allows us to skip the weird boolean check for passage in line 70. It is also less work on my part. 

I will do that tomorrow.
