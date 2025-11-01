From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] web-apps: init at 2.0.1
Date: Sat, 01 Nov 2025 15:52:34 +0000
Message-ID: <457517.rc2483774227@nixpkgs.nixlore.dev>
In-Reply-To: <457517.rc2483734226@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev> <457517.rc2483734226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517#discussion_r2483774227
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = " Web applications at your fingertips.";
> +    homepage = "https://github.com/cosmic-utils/web-apps";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ berrij ];
> +  };

Oh, yes, I am sorry. I just forgot to check the license.
