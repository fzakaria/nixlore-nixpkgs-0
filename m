From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 13:30:56 +0000
Message-ID: <563253.rc4016133117@nixpkgs.nixlore.dev>
In-Reply-To: <563253.rc4015922931@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.rc4015922931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4016133117
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Secure, hardened, and improved implementation of Network Time Protocol";
> +    homepage = "https://www.ntpsec.org/";

Hi,

The main git source is gitlab, github is only a mirror.
https://github.com/user-attachments/assets/b5d48e0a-a354-4274-8184-8ba1f435c492

Best Regards
