From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Tue, 24 Nov 2026 21:44:47 +0000
Message-ID: <543550.rc4686971101@nixpkgs.nixlore.dev>
In-Reply-To: <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.patch.5470003c382b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r4686971101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -9,16 +9,20 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> -    owner = "natumbri";
> -    repo = "mopidy-youtube";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-iFt7r8Ljymc+grNJiOClTHkZOeo7AcYpcNc8tLMPROk=";
> +  src = fetchPypi {

fetchFromGitHub is preferred
