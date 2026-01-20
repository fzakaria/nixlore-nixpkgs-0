From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.5.4 -> 4.5.5
Date: Tue, 20 Jan 2026 18:57:23 +0000
Message-ID: <482021.rc2709685836@nixpkgs.nixlore.dev>
In-Reply-To: <482021.patch.f89a29e9897a@nixpkgs.nixlore.dev>
References: <482021@nixpkgs.nixlore.dev> <482021.patch.f89a29e9897a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482021#discussion_r2709685836
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -5,14 +5,14 @@
> [...]
>      owner = "mastodon";
>      repo = "mastodon";
>      rev = "v${version}";
> -    hash = "sha256-nA5lxp8U+UtwrfLqvQmThMIQBdkx5rSc3P0MBrMwwSU=";
> +    hash = "sha256-3tu7HYrJ+32yIgO6zVBokPTt66zICZOBzRFAeEVidWo=";
>      passthru = {
>        inherit version;
>        yarnHash = "sha256-2MOl6kHidkGU2I/cZaUmbQCiEl9SDfL/j9fT/6eNdFA=";

Need to update `yarnHash`:
```
yarnHash = "sha256-2MOl6kHidkGU2I/cZaUmbQCiEl9SDfL/j9fT/6eNdFA=";
```
