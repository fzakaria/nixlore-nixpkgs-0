From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Tue, 26 Aug 2025 07:29:22 +0000
Message-ID: <428670.rc2300066435@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2299034575@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2299034575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2300066435
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-inkjet-printer-workforce-840-series/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    license = with lib.licenses; [
> +      lgpl21
> +      epson
> +    ];
> +    maintainers = with lib.maintainers; [ heichro ];
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"

I only built the package, I didn't test it. An `i686-linux` machine is missing for that. I'm not sure how to test it. In a virtual machine?

As described and recommended in the manual, I chose to build from source. I thought that it would then be built according to the platform. Isn't that the case?

It's absolutely fine to restrict it to the `x86_86-linux` platform. So it would be best to remove the `i686-linux` part, correct?
