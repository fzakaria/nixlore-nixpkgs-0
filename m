From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blogr-cli: init at 0.5.1
Date: Sun, 25 Oct 2026 23:53:06 +0000
Message-ID: <579017.rc4373000823@nixpkgs.nixlore.dev>
In-Reply-To: <579017.patch.9d674350e27b@nixpkgs.nixlore.dev>
References: <579017@nixpkgs.nixlore.dev> <579017.patch.9d674350e27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579017#discussion_r4373000823
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9828,6 +9828,12 @@
> [...]
>      name = "Franz Thoma";
>    };
> +  fnl = {
> +    name = "Finn Loske";
> +    email = "nixos@finnloske.de";
> +    github = "benular";
> +    githubId  = 136812920;
> +  };

Changes to `maintainer-list.nix` should be made in a separate commit, titled `maintainers: add fnl`
