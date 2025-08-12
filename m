From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Tue, 12 Aug 2025 19:48:34 +0000
Message-ID: <430436.rc2271016460@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2267302666@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2267302666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2271016460
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Distributed reliable key-value store for the most critical data of a distributed system";
> +    downloadPage = "https://github.com/etcd-io/etcd";
> +    license = lib.licenses.asl20;
> +    homepage = "https://etcd.io/";
> +    maintainers = with lib.maintainers; [ dtomvan ];

I see... You have 10x the PRs merged compared to me anyways. So I am sorry that that interaction happened to you. I don't see maintainer status as a big honor or something, just that you get pinged because you opted in (and also that you claim to, well, _maintain_ the package 😅 ). Well... I guess you are the first unwritten maintainer of nixpkgs packages...

Funnily enough, the person who got angry at you for adding yourself as maintainer to "his package" hasn't opened a PR since...
