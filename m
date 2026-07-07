From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devsy, devsy-desktop: init at 1.16.2
Date: Tue, 07 Jul 2026 12:48:01 +0000
Message-ID: <539095.rc3536524140@nixpkgs.nixlore.dev>
In-Reply-To: <539095.patch.de4c7343303f@nixpkgs.nixlore.dev>
References: <539095@nixpkgs.nixlore.dev> <539095.patch.de4c7343303f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539095#discussion_r3536524140
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devsy/package.nix b/pkgs/by-name/de/devsy/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-/2u3CC1RCSeHiEX7iQmrHwry36rGYzcdVcXynhl1G6k=";
> +  };
> +
> +  vendorHash = "sha256-z1M97gkAlfS6JTm3IP6XV+mSZRRYWXxg4qN5XpQKLa4=";
> +
> +  subPackages = [ "." ];
> +
> +  doCheck = false;

Could you clarify why? Please try to enable the tests, or add a comment explaining why they need to stay disabled
