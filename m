From: "rubdos" <rubdos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisperfish: init at 0-unstable-2027-07-17
Date: Tue, 21 Apr 2026 19:13:58 +0000
Message-ID: <511123.rc3119785529@nixpkgs.nixlore.dev>
In-Reply-To: <511123.patch.23e96a06ceee@nixpkgs.nixlore.dev>
References: <511123@nixpkgs.nixlore.dev> <511123.patch.23e96a06ceee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511123#discussion_r3119785529
X-GitHub-Login: rubdos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisperfish/package.nix b/pkgs/by-name/wh/whisperfish/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ''
> +  + lib.optionalString withVoipSupport ''
> +    # add gstreamer plugins path to the wrapper
> +    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
> +  '';
> +
> +  meta = {
> +    description = "Signal client originally for SailfishOS";

```suggestion
    description = "Signal client originally for Sailfish OS";
```

I believe this is the preferred spelling
