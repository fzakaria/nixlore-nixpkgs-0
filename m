From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Festival support with modules programs and service
Date: Mon, 29 Jun 2026 11:33:37 +0000
Message-ID: <536089.rc3491356636@nixpkgs.nixlore.dev>
In-Reply-To: <536089.rc3487907322@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev> <536089.rc3487907322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089#discussion_r3491356636
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/festival.nix b/nixos/modules/programs/festival.nix
> @@ -0,0 +1,104 @@
> [...]
> +      speechdSupport = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          Enables support for interoperebilly on festivals side between festival and speech-dispathcer.
> +          Note:
> +           - Do not add to many voices to festival
> +           - Festival still needs to be avaliable as a daemon (see {option}`sevices.festival`)

Thanks you
