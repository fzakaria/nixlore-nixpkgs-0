From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources.sourceByGlobs: init function
Date: Thu, 16 Apr 2026 23:25:30 +0000
Message-ID: <462272.rc3096951596@nixpkgs.nixlore.dev>
In-Reply-To: <462272.patch.01bdc186ae9b@nixpkgs.nixlore.dev>
References: <462272@nixpkgs.nixlore.dev> <462272.patch.01bdc186ae9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462272#discussion_r3096951596
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -507,6 +514,107 @@ let
> [...]
> +  /**
> +    Filter sources by a list of double star glob patterns.
> +
> +    # Inputs
> +
> +    `src`
> +
> +    : 1\. Function argument

Can you add a proper one liner description?
