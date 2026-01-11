From: "lvanasse" <lvanasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracecompass: init at 11.2.0
Date: Sun, 11 Jan 2026 14:46:32 +0000
Message-ID: <478786.rc2679652589@nixpkgs.nixlore.dev>
In-Reply-To: <478786.rc2678999787@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev> <478786.rc2678999787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786#discussion_r2679652589
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    description = "Eclipse Trace Compass trace event analyzer";
> +    longDescription = ''
> +      Trace Compass is an Eclipse application for analyzing and visualizing traces and logs.
> +      It helps diagnose performance issues in the Linux kernel, Android, and other systems
> +      by understanding what the system is doing over time.
> +    '';
> +    homepage = "https://www.eclipse.org/tracecompass/";
> +    changelog = "https://download.eclipse.org/tracecompass/doc/stable/release-notes/TraceCompass-''${version}.html";

I did put just the GitHub changelog page instead. I felt like that gave the best overview of it.
