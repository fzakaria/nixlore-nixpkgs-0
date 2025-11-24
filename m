From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Mon, 24 Nov 2025 19:13:19 +0000
Message-ID: <463630.rc2557411693@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2557186646@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2557186646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2557411693
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -118,8 +114,8 @@ mkYarnPackage rec {
>        A Synapse module is also available to apply the same rulesets the bot
>        uses across an entire homeserver.
>      '';
> -    license = licenses.afl3;
> -    maintainers = with maintainers; [ RorySys ];
> +    license = lib.licenses.afl3;

I have asked upstream, it's apparently just AFL-3.0 that's relevant (as the other licenses are for other files like docs, and Apache-2.0 is solely there for attribution reasons in other files, and not relevant in the context of build outputs)
