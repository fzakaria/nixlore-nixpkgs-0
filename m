From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Waterfox: init 6.6.3
Date: Fri, 03 Oct 2025 02:13:39 +0000
Message-ID: <448095.rc2400581244@nixpkgs.nixlore.dev>
In-Reply-To: <448095.rc2400419615@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev> <448095.rc2400419615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095#discussion_r2400581244
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Privacy-focused, multi-platform web browser";
> +    homepage = "https://www.waterfox.net/";
> +    license = lib.licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [

@cmdorexe

I wanted to clarify the requirement mentioned in the README.

To proceed with this package, you will first need to find a co-maintainer who has merge permissions (a committer). This is the reason why the previous PR unfortunately stalled.

Given this requirement, I would strongly suggest you package it in NUR (Nix User Repository), where you can maintain and manage it with more flexibility: https://github.com/nix-community/NUR

Thank you for your effort!
