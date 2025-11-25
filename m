From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: add dontPublish flag
Date: Tue, 25 Nov 2025 00:23:15 +0000
Message-ID: <464749.rc2558108414@nixpkgs.nixlore.dev>
In-Reply-To: <464749.patch.2ce3397562aa@nixpkgs.nixlore.dev>
References: <464749@nixpkgs.nixlore.dev> <464749.patch.2ce3397562aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464749#discussion_r2558108414
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -38,6 +38,7 @@ let
>        # Unfortunately, dotnet has no method for doing this automatically.
>        # If unset, all executables in the projects root will get installed. This may cause bloat!
>        executables ? null,
> +      dontPublish ? false,

You know the conventions better than I do, but in a vacuum I find double-negatives more confusing; `publish ? true` would presumably be the positive way to phrase this.
