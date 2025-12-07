From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Sun, 07 Dec 2025 07:13:03 +0000
Message-ID: <466876.rc2596124850@nixpkgs.nixlore.dev>
In-Reply-To: <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev> <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#discussion_r2596124850
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-hid-bpf/package.nix b/pkgs/by-name/ud/udev-hid-bpf/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  hardeningDisable = [
> +    "zerocallusedregs"
> +  ];
> +
> +  meta = with lib; {
> +    description = "An automatic HID-BPF loader based on udev events written in rust";
> +    homepage = "https://gitlab.freedesktop.org/libevdev/udev-hid-bpf";
> +    license = licenses.gpl2Plus;

`SPDX-License-Identifier` lines in the source code says `lib.licenses.gpl2Only`, not plus
