From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sonarr: conditionally provision required directories with StateDirectory
Date: Sun, 01 Feb 2026 20:57:08 +0000
Message-ID: <479148.rc2751947490@nixpkgs.nixlore.dev>
In-Reply-To: <479148.patch.1636693d94e0@nixpkgs.nixlore.dev>
References: <479148@nixpkgs.nixlore.dev> <479148.patch.1636693d94e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479148#discussion_r2751947490
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
> @@ -35,24 +40,36 @@ in
> [...]
> +        description = ''
> +          Group account under which Sonarr runs.
> +
> +          <note><para>
> +          If left as the default value this group will automatically be created
> +          on system activation, otherwise you are responsible for
> +          ensuring the group exists before the Sonarr service starts.
> +          </para></note>

```suggestion
          ::: {.note}
          If left as the default value this group will automatically be created
          on system activation, otherwise you are responsible for
          ensuring the group exists before the Sonarr service starts.
          :::
```
