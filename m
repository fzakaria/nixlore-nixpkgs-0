From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 14:54:14 +0000
Message-ID: <494870.rc3155082333@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3114027013@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3114027013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3155082333
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,273 @@
> [...]
> +            }
> +            {
> +              flag = "add-dot-ignore";
> +              values = p.files.ignoreDotFiles;
> +            }
> +          ];
> +
> +          # Single dispatcher: null → skip, bool → boolToString, else → toString

sounds reasonable, this may lead some unexpected behavior. :)
