From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Sun, 16 Aug 2026 16:36:20 +0000
Message-ID: <551369.rc3792237496@nixpkgs.nixlore.dev>
In-Reply-To: <551369.rc3789797073@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev> <551369.rc3789797073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#discussion_r3792237496
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,128 +1,72 @@
> [...]
> +  rust-rover = rust-rover; # Added 2026-08-15
> +  webstorm = webstorm; # Added 2026-08-15
>  
>    # Deprecated products and aliases.
> -
>    aqua = throw "jetbrains.aqua: Aqua has been removed as it has been discontinued by JetBrains";
> -
>    idea-community = throw "jetbrains.idea-community: IntelliJ IDEA Community has been removed as it has been discontinued by JetBrains. Either switch to 'jetbrains.idea-oss' or 'jetbrains.idea'. See: https://blog.jetbrains.com/idea/2025/07/intellij-idea-unified-distribution-plan/";

I mean, if I do the move and just make `jetbrains.*` implicit aliases, we could still tell users to use the new names in these old aliases right? The new names are the new canonical ones and will work from that point on.
