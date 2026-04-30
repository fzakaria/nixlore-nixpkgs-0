From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: use --set-default for GH_TELEMETRY env var
Date: Thu, 30 Apr 2026 18:53:00 +0000
Message-ID: <515125.rc3170186770@nixpkgs.nixlore.dev>
In-Reply-To: <515125.rc3170160333@nixpkgs.nixlore.dev>
References: <515125@nixpkgs.nixlore.dev> <515125.rc3170160333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515125#discussion_r3170186770
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
> @@ -6,7 +6,6 @@
>    stdenv,
>    testers,
>    makeWrapper,
> -  enableTelemetry ? false,

It was only added a couple of hours ago: https://github.com/NixOS/nixpkgs/pull/515047
