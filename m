From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Fri, 02 Oct 2026 17:51:55 +0000
Message-ID: <566366.rc4168340354@nixpkgs.nixlore.dev>
In-Reply-To: <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.patch.29d49faeb20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4168340354
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # TZ=America/Boise is not picked up in the darwin sandbox and falls back to UTC
> +    "test_log_timestamp_timezone_local"
> +  ];
> +
> +  pythonImportsCheck = [ "durdraw" ];
> +
> +  meta = {
> +    description = "ASCII, Unicode and ANSI art editor for Unix-like systems";

Change this to `ASCII, Unicode and ANSI art editor`

The for unix-like... isn't helpful or neccessary.

I'll give this a better look over in a bit
