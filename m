From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Mon, 11 Aug 2025 20:09:46 +0000
Message-ID: <432559.rc2267909466@nixpkgs.nixlore.dev>
In-Reply-To: <432559.rc2267095463@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.rc2267095463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2267909466
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    license = lib.licenses.eupl12;
> +    longDescription = ''
> +      Compatibility tool for sim racing pedals and force feedback steering wheels.
> +      Helps with wheel and pedal detection by creating virtual devices with extended capabilities.
> +      Facilitates merging devices, range adjustments, custom curves, button to axis and axis to button mappings.
> +    '';
> +    homepage = "https://gitlab.com/openirseny/protopedal";
> +    platforms = lib.platforms.linux;

I'm afraid, I don't know. (Obiously, I am quite a bloody beginner in nixpkgs packaging. Many thanks for taking your time for this PR @yzhou216 and @acid-bong.)

Since I currently do not have any other platform at hand I cannot test it quickly, I think. Can you give me a hint how to do a cross-platform build (if that is what's needed to be able to answer your question)?
