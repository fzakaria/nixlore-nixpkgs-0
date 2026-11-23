From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] home-assistant: 2026.11.2 -> 2026.11.3
Date: Mon, 23 Nov 2026 23:58:28 +0000
Message-ID: <592317.rc4673662539@nixpkgs.nixlore.dev>
In-Reply-To: <592317.rc4673633658@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev> <592317.rc4673633658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317#discussion_r4673662539
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
> @@ -10,13 +10,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "droans";
>    domain = "mass_queue";
> -  version = "0.10.4";
> +  version = "0.12.0-b.1";

Clearly marked pre-release: https://github.com/droans/mass_queue/releases
