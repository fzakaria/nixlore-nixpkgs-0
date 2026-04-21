From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 21 Apr 2026 01:42:26 +0000
Message-ID: <494870.rc3114567851@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040604751@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040604751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3114567851
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
> @@ -0,0 +1,478 @@
> [...]
> +          inherit passwordFile;
> +          paths = [ "/opt" ];
> +          timerConfig = null;
> +          web = {
> +            enable = true;
> +            address = "127.0.0.1:9999";
> +            serverPasswordFile = webPasswordFile;
> +          };

If we can test every testable repository possibility, it is great, because we bootstrap the repository from cli(the cli interface may change in the future).
