From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-gui: migrate to by-name
Date: Sat, 29 Nov 2025 16:29:03 +0000
Message-ID: <466306.rc2573085842@nixpkgs.nixlore.dev>
In-Reply-To: <466306.patch.8b42439bdb2e@nixpkgs.nixlore.dev>
References: <466306@nixpkgs.nixlore.dev> <466306.patch.8b42439bdb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466306#discussion_r2573085842
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtr-gui/package.nix b/pkgs/by-name/mt/mtr-gui/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  mtr,
> +}:
> +
> +mtr.override {
> +  withGtk = true;
> +}

Missing semicolon at the end of the expression. The `mtr.override` call should be terminated with a semicolon (`;`).
