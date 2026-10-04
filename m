From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sun, 04 Oct 2026 12:23:59 +0000
Message-ID: <494870.rc4177552368@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc4132919621@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc4132919621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r4177552368
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
> @@ -0,0 +1,259 @@
> [...]
> +                    of the kopia source identifier (`user@host:/path`) is
> +                    derived from this by default; override independently with
> +                    {option}`source.user`.
> +                  '';
> +                };
> +
> +                source = {
> +                  user = lib.mkOption {

@no-mood, thanks for your help and feedback.

Allowing the user to specify what they want is what we want. And "each distinct user needs its own Kopia connection and private directories" may be the suitable way to handle this complexity. However some Kopia or systemd mechanisms may help us handle those permissions much more cleanly, so we can discuss them further. 

And currently, I would be conscripted into military service, so there is almost no time to handle discussions in the next four months. So I might want to defer discussion of this potential problem after this MR. And this potential problem can resolved in a follow-up~
