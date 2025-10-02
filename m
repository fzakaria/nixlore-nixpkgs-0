From: "moinakb001" <moinakb001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-sync: Add package brave-sync to nixpkgs.
Date: Thu, 02 Oct 2025 19:30:19 +0000
Message-ID: <448018.rc2399869158@nixpkgs.nixlore.dev>
In-Reply-To: <448018.rc2399684710@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev> <448018.rc2399684710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018#discussion_r2399869158
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-sync/package.nix b/pkgs/by-name/go/go-sync/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-w"
> +    "-X github.com/brave/go-sync/server.version=${version}"
> +    "-X github.com/brave/go-sync/server.buildTime=${buildTimestamp}"
> +    "-X github.com/brave/go-sync/server.commit=${commitId}"
> +  ];
> +
> +  checkFlags = [
> +    "-skip ^.*"

Is that satisfactory?
