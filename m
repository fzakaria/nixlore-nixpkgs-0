From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Tue, 17 Mar 2026 18:11:02 +0000
Message-ID: <455938.rc2948666233@nixpkgs.nixlore.dev>
In-Reply-To: <455938.rc2947742941@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev> <455938.rc2947742941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2948666233
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    # Replace bundled Java binaries with symlinks to Nix-provided JRE
> +    ln -sf ${jre}/bin/java $out/bin/java
> +    ln -sf ${jre}/bin/keytool $out/bin/keytool
> +
> +    wrapProgram $out/bin/smithy \
> +      --set JAVA_HOME "${jre}" \
> +      --set JAVACMD "${jre}/bin/java" \

addressed 👍
