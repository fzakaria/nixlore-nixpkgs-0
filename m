From: "ArikRahman" <ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Tue, 04 Aug 2026 02:58:22 +0000
Message-ID: <543118.rc3709127316@nixpkgs.nixlore.dev>
In-Reply-To: <543118.rc3708338522@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.rc3708338522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3709127316
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
> +    homepage = "https://jank-lang.org";
> +    license = licenses.mpl20;
> +    maintainers = [ ];

I agree, I thought it would the commit would apply to this fork but I guess not. Will close.
