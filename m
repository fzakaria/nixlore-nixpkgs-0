From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librice: init at 0.3.0
Date: Sun, 29 Mar 2026 12:04:33 +0000
Message-ID: <504508.rc3006104861@nixpkgs.nixlore.dev>
In-Reply-To: <504508.patch.63a3c65242cf@nixpkgs.nixlore.dev>
References: <504508@nixpkgs.nixlore.dev> <504508.patch.63a3c65242cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504508#discussion_r3006104861
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2807,6 +2807,12 @@
>      github = "azazak123";
>      githubId = 50211158;
>    };
> +  azban = {
> +    name = "azban";
> +    matrix = "azban@matrix.org";

```suggestion
    matrix = "@azban:matrix.org";
```

You probably mean `@azban:matrix.org`. If that is the case feel free to send a follow-up PR. I am going to merge this as I am going to merge #504373 that rebuilds webkitgtk.
