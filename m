From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Sat, 25 Oct 2025 15:29:46 +0000
Message-ID: <454770.rc2462911377@nixpkgs.nixlore.dev>
In-Reply-To: <454770.rc2462321577@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev> <454770.rc2462321577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#discussion_r2462911377
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch b/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch
> @@ -0,0 +1,41 @@
> [...]
> +     )
> + endif()
> + 
> +-install(TARGETS json double-conversion
> ++install(TARGETS json
> +     ARCHIVE DESTINATION lib
> +     LIBRARY DESTINATION lib
> +     RUNTIME DESTINATION bin

done.
