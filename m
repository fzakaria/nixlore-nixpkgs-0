From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.elegoo_printer: init at 2.3.5
Date: Mon, 27 Oct 2025 23:46:24 +0000
Message-ID: <456064.rc2467466977@nixpkgs.nixlore.dev>
In-Reply-To: <456064.patch.c949fa8b9516@nixpkgs.nixlore.dev>
References: <456064@nixpkgs.nixlore.dev> <456064.patch.c949fa8b9516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456064#discussion_r2467466977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix

```suggestion
  nix-update-script,

  # dependencies
  colorlog,
  loguru,
  websocket-client,
  websockets,

  # tests
  aiohttp,
  home-assistant,
  pytestCheckHook,
```

I think this is the cleaner split.
