From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: 0.1.5 -> 0.2.0
Date: Tue, 16 Dec 2025 13:53:52 +0000
Message-ID: <471312.rc2623374734@nixpkgs.nixlore.dev>
In-Reply-To: <471312.rc2623237638@nixpkgs.nixlore.dev>
References: <471312@nixpkgs.nixlore.dev> <471312.rc2623237638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471312#discussion_r2623374734
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
> @@ -61,10 +267,28 @@ in
>            Extra command-line arguments pass to angrr.
>          '';
>        };
> +      config = lib.mkOption {

Thank you! Fixed in <https://github.com/NixOS/nixpkgs/commit/62ea5b9ae7d4329475089f60232ee1426d9547a9>, [diff](https://github.com/NixOS/nixpkgs/compare/bf03cab0c4eb6d1196b55cf181d2ac22106c931c..62ea5b9ae7d4329475089f60232ee1426d9547a9).

After force push, a check failed due to a GitHub 504: <https://github.com/NixOS/nixpkgs/actions/runs/20270208633/job/58203716735?pr=471312>.
