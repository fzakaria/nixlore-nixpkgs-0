From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 20:21:11 +0000
Message-ID: <430436.rc2249383245@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2249372054@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2249372054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249383245
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  inherit meta version;
> +
> +  passthru = {
> +    deps = {
> +      inherit etcdserver etcdutl etcdctl;
> +    };
> +    # Fix-Me: Tests for etcd 3.6 needs work.

In practice, it just needs work. Last time I tried to make tests work I had issues with the way things are currently structured. I currently don't have the time to properly structure tests. My plan was to sort tests in another future PR.

I did encounter some plumbing problem when trying to sort tests. I know it will take (way) more time to sort tests.
