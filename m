From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.orgmode: enable tests
Date: Sun, 25 Jan 2026 18:01:41 +0000
Message-ID: <483694.c3797023398@nixpkgs.nixlore.dev>
In-Reply-To: <483694@nixpkgs.nixlore.dev>
References: <483694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483694#issuecomment-3797023398
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an eval error 

       >        … while evaluating the value passed for the lambda argument
       >          at /nix/store/0dq2ngmznfl2ahww3kv1glyazs2ylnjx-source/pkgs/development/lua-modules/lib.nix:124:11:
       >           123|         lib.lists.map (
       >           124|           { name, dep }:
       >              |           ^
       >           125|           {
       >
       >        error: expected a set but found null: null
