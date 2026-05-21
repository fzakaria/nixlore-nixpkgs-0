From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:01:32 +0000
Message-ID: <505127.rc3279258542@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.6f45ba6c6d76@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.6f45ba6c6d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279258542
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6680,6 +6680,12 @@
> [...]
>      name = "Derek Collison";
>    };
> +  DerGrumpf = {
> +    email = "p.keier@beyerstedt-it.de";
> +    github = "DerGrumpf";
> +    githubId = 17272572;
> +    name = "Phil Keier";
> +  };

please keep this as a separate commit (and squash the email update in there)
