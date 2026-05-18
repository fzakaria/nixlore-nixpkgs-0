From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: disable flaky test_recipe_browser_qt test
Date: Mon, 18 May 2026 16:04:42 +0000
Message-ID: <519020.rc3260340154@nixpkgs.nixlore.dev>
In-Reply-To: <519020.patch.55cf6e1eaab8@nixpkgs.nixlore.dev>
References: <519020@nixpkgs.nixlore.dev> <519020.patch.55cf6e1eaab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519020#discussion_r3260340154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -248,6 +248,10 @@ stdenv.mkDerivation (finalAttrs: {
>          # eglInitialize: Failed to get system egl display
>          # Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
>          "test_recipe_browser_webengine"
> +        # Flakey test, occasionally errors with python exception:
> +        # urllib.error.URLError: <urlopen error NetworkError.RemoteHostClosedError: Connection closed>
> +        # Functionality not many people use

```suggestion
```
I think the test being flaky is enough, lets not debate if that is an often used feature
