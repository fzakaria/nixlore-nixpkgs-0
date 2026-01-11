From: "MathisWellmann" <MathisWellmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hongdown: init at 0.3.2
Date: Sun, 11 Jan 2026 12:12:23 +0000
Message-ID: <478761.rc2679488785@nixpkgs.nixlore.dev>
In-Reply-To: <478761.rc2679008578@nixpkgs.nixlore.dev>
References: <478761@nixpkgs.nixlore.dev> <478761.rc2679008578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478761#discussion_r2679488785
X-GitHub-Login: MathisWellmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hongdown/package.nix b/pkgs/by-name/ho/hongdown/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-dXDzzXNy5noOVCTmzueospo9xJdwdDswAWpkkFBOeLQ=";
> +  };
> +  cargoHash = "sha256-lV+lPM/AAnhvoekR5iEWbes9aShqTbkDCJSw56eqUgI=";
> +  meta = {
> +    description = "Markdown formatter that enforces Hong Minhee's Markdown style conventions";
> +    mainProgram = "hongdown";
> +    homepage = "https://github.com/dahlia/hongdown";
> +    license = lib.licenses.gpl3;

Ahh, I see `gpl3` being marked as deprecated.
In that case I set it to `gpl3Plus` because the `Cargo.toml` specifies it as such:
https://github.com/dahlia/hongdown/blob/191dbab200f002450cb7efc5b19656a530e52755/Cargo.toml#L5
Pushed the fix now
