From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sun, 07 Jun 2026 19:18:09 +0000
Message-ID: <487838.rc3369936632@nixpkgs.nixlore.dev>
In-Reply-To: <487838.patch.3a1906969dca@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev> <487838.patch.3a1906969dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#discussion_r3369936632
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -115,6 +116,7 @@ decorate (
>          "repo"
>          "tag"
>          "rev"
> +        "functionName"

Ah! I see it now. You did exclude it.
