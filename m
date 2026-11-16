From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Mon, 16 Nov 2026 11:38:57 +0000
Message-ID: <570031.rc4585238610@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4585238610
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = {
> +    description = "Serial port programming in C++";
> +    homepage = "https://github.com/crayzeewulf/libserial";
> +    changelog = "https://github.com/crayzeewulf/libserial/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.bugsaplenty ];
> +    platforms = lib.platforms.unix;

Upstream readme says:

> LibSerial provides a convenient, object oriented approach to accessing serial ports on Linux operating system.

So this is Linux only IMO
