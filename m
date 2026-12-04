From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.fmd: init at 1.2.2
Date: Fri, 04 Dec 2026 17:47:41 +0000
Message-ID: <594902.rc4803571653@nixpkgs.nixlore.dev>
In-Reply-To: <594902.rc4803511701@nixpkgs.nixlore.dev>
References: <594902@nixpkgs.nixlore.dev> <594902.rc4803511701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594902#discussion_r4803571653
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/fmd/package.nix b/pkgs/servers/home-assistant/custom-components/fmd/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-+mXE9z9MeEfslV+cuo1Go3AZHwogccncM8kDOiAskqw=";
> +  };
> +
> +  patches = [
> +    # Fix doubled device tracker entity ID on HA 2026.4
> +    # Needed in order for tests to pass
> +    #  https://github.com/devinslick/home-assistant-fmd/pull/55
> +    (fetchpatch {

Oh, I thought I'd done that already ^^'

Updated 👍
