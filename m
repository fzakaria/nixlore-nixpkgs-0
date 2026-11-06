From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 14:26:05 +0000
Message-ID: <582477.rc4493449800@nixpkgs.nixlore.dev>
In-Reply-To: <582477.patch.2b1a5578ea67@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev> <582477.patch.2b1a5578ea67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#discussion_r4493449800
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix b/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  vendorHash = "sha256-tcDvjvh8ZwxRfTD8/rZwNanIxqN7UMFd2p6F3Yid4iM=";
> +
> +  __structuredAttrs = true;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

-s and -w are unncecessary because stripping already happens in stdenv fixupPhase.
