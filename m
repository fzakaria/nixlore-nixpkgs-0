From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibe-kanban: init at 0.0.155
Date: Mon, 11 May 2026 05:19:36 +0000
Message-ID: <481048.rc3216500410@nixpkgs.nixlore.dev>
In-Reply-To: <481048.patch.82d5bd975ed1@nixpkgs.nixlore.dev>
References: <481048@nixpkgs.nixlore.dev> <481048.patch.82d5bd975ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481048#discussion_r3216500410
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe-kanban/package.nix b/pkgs/by-name/vi/vibe-kanban/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/server $out/bin/vibe-kanban
> +    wrapProgram $out/bin/vibe-kanban
> +  '';
> +
> +  meta = {
> +    description = "Get 10X more out of Claude Code, Gemini CLI, Codex, Amp and other coding agents";

This description shouldn't be phrased like an advertisement, but instead about what the package does. You'd know better than I, but maybe something along the lines of "Tool for planning and coordinating work done by AI"?
