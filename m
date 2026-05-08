From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Fri, 08 May 2026 13:43:32 +0000
Message-ID: <506089.rc3209049825@nixpkgs.nixlore.dev>
In-Reply-To: <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.patch.90cdc6283e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3209049825
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -23,6 +23,10 @@
>    withMoonlight ? false,
>    moonlight,
>    commandLineArgs ? "",
> +  krispSrc ? null,
> +  withKrisp ? withVencord || withEquicord || withMoonlight,

It would make sense to me to have `|| withOpenASAR` as well since all the other client mods are covered
