From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Tue, 14 Apr 2026 10:29:52 +0000
Message-ID: <453305.rc3078796870@nixpkgs.nixlore.dev>
In-Reply-To: <453305.rc3077941454@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.rc3077941454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r3078796870
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/ssh-backdoor.nix b/nixos/tests/nixos-test-driver/ssh-backdoor.nix
> @@ -0,0 +1,41 @@
> [...]
> +          [
> +            "${lib.getExe pkgs.openssh}",
> +            "-vvv",
> +            f"vsock-mux/{host_socket}",
> +            "-o",
> +            "User=root",
> +            "-F",
> +            # FIXME not needed anymore with systemd 258

Thanks for the reminder. Will do throughout the day and let you know :)
