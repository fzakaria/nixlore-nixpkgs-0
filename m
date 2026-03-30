From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 07:34:14 +0000
Message-ID: <504873.rc3008060071@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.e8a1870dcb8a@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.e8a1870dcb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3008060071
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -795,6 +795,17 @@
> [...]
> +    github = "agentelement";
> +    githubId = 38045210;
> +    name = "AgentElement";
> +    keys = [
> +      {
> +        fingerprint = "D37E 581D AD71 2378 A622  5BC0 CD13 9E3B 4354 34F1";
> +      }
> +    ];

```suggestion
    keys = [ { fingerprint = "D37E 581D AD71 2378 A622  5BC0 CD13 9E3B 4354 34F1"; } ];
```
