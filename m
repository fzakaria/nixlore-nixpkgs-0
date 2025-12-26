From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildHomeAssistantComponent: reintroduce nativeCheckInputs
Date: Fri, 26 Dec 2025 16:41:31 +0000
Message-ID: <473565.rc2648439766@nixpkgs.nixlore.dev>
In-Reply-To: <473565.patch.2bbd19720343@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev> <473565.patch.2bbd19720343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565#discussion_r2648439766
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
> @@ -62,7 +62,7 @@ home-assistant.python.pkgs.buildPythonPackage (
>    }
>    // removeAttrs args [
>      "meta"
> -    "nativeCheckInputs"
> +    "nativeBuildInputs"

Great find, but the commit message does not explain why you are swapping these.
