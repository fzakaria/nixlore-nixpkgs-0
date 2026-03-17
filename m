From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Tue, 17 Mar 2026 16:08:47 +0000
Message-ID: <500725.rc2947913770@nixpkgs.nixlore.dev>
In-Reply-To: <500725.patch.ffece1b268b9@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev> <500725.patch.ffece1b268b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#discussion_r2947913770
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  cargoHash = "sha256-tzgxffwXd331Sz1xftXNBowqud29pKvbw+Epv01xOiQ=";
> +
> +  meta = {
> +    description = "Modern Embedded SQL Database written in Rust";
> +    homepage = "https://stoolap.io/";
> +    license = lib.licenses.asl20;
> +    mainProgram = "stoolap";

Must add yourself to maintainers for this one, packages can't be submitted already orphaned. Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
