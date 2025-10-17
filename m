From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.dupes: init at 0-unstable-2025-10-16
Date: Fri, 17 Oct 2025 13:04:57 +0000
Message-ID: <452876.rc2439968710@nixpkgs.nixlore.dev>
In-Reply-To: <452876.patch.80edf81c02b4@nixpkgs.nixlore.dev>
References: <452876@nixpkgs.nixlore.dev> <452876.patch.80edf81c02b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452876#discussion_r2439968710
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17586,6 +17586,12 @@
> [...]
>      keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];
>    };
> +  mshnwq = {
> +    email = "mshnwq.com@gmail.com";
> +    github = "mshnwq";
> +    githubId = 68467027;
> +    name = "Hayan Al-Machnouk";
> +  };


Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
