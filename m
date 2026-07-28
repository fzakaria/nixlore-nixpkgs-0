From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-egui: init at 0-unstable-2026-07-10
Date: Tue, 28 Jul 2026 01:19:36 +0000
Message-ID: <546505.rc3662070578@nixpkgs.nixlore.dev>
In-Reply-To: <546505.rc3662037779@nixpkgs.nixlore.dev>
References: <546505@nixpkgs.nixlore.dev> <546505.rc3662037779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546505#discussion_r3662070578
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinentry-egui/package.nix b/pkgs/by-name/pi/pinentry-egui/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  meta = {
> +    description = "Modern, native Wayland pinentry implementation for GPG using egui";
> +    homepage = "https://github.com/dsociative/pinentry-egui";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];

Sorry, I was unclear- I added the call to `OR` (because the upstream says you can use MIT *or* ASL 20, at your choice) and when you add the `OR` part, `treefmt` will ask you to put it in the weird format I gave (IIRC).
