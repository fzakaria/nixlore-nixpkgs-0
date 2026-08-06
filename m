From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.7.4 -> 2026.8.0
Date: Thu, 06 Aug 2026 13:08:14 +0000
Message-ID: <549606.rc3729020423@nixpkgs.nixlore.dev>
In-Reply-To: <549606.patch.2aae0d9bf9b8@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev> <549606.patch.2aae0d9bf9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606#discussion_r3729020423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -425,6 +423,8 @@ python3Packages.buildPythonApplication rec {
>    requirementsTest = with python3Packages; [
>      # test infrastructure (selectively from requirement_test.txt)
>      freezegun
> +    #mypy
> +    #pygithub

?
