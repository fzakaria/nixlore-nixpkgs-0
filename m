From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sun, 09 Aug 2026 11:31:05 +0000
Message-ID: <550244.rc3743627976@nixpkgs.nixlore.dev>
In-Reply-To: <550244.rc3741236184@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev> <550244.rc3741236184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3743627976
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  autoPatchelfHook,
> +  bash,
> +  cairo,
> +  fd,
> +  git,
> +  gnutar,
> +  makeWrapper,
> +  nodejs_26,

Good catch! It was just to keep it at the latest version. However, yep, you will need to manually update the node version, instead of letting Nixpkgs update the default. Changed.
