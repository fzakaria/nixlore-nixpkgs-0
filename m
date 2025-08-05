From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merchant: init at 1.0.5
Date: Tue, 05 Aug 2025 22:32:57 +0000
Message-ID: <428749.rc2255471020@nixpkgs.nixlore.dev>
In-Reply-To: <428749.rc2233615748@nixpkgs.nixlore.dev>
References: <428749@nixpkgs.nixlore.dev> <428749.rc2233615748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428749#discussion_r2255471020
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merchant/package.nix b/pkgs/by-name/me/merchant/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Clone of the classic terminal UI game Drug Wars";
> +    longDescription = ''
> +      A clone of the classic terminal UI game Drug Wars, but now set
> +      on a merchant ship in the 18th century.
> +    '';
> +    homepage = "https://github.com/samgqroberts/merchant";
> +    license = lib.licenses.unfree;

@Aleksanaa This is fixed up upstream
