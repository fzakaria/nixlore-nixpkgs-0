From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Thu, 07 May 2026 16:23:20 +0000
Message-ID: <517036.rc3203013356@nixpkgs.nixlore.dev>
In-Reply-To: <517036.patch.25f55a0e0b02@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev> <517036.patch.25f55a0e0b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#discussion_r3203013356
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakecloud/package.nix b/pkgs/by-name/fa/fakecloud/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    package = fakecloud;
> +    command = "fakecloud --version";
> +  };
> +
> +  meta = {
> +    description = "Free, open-source AWS emulator (LocalStack alternative)";
> +    homepage = "https://github.com/faiscadev/fakecloud";
> +    downloadPage = "https://github.com/faiscadev/fakecloud/releases";

these two can safely be set by default
