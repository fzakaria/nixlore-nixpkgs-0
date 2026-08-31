From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 05:47:58 +0000
Message-ID: <558216.rc3892011714@nixpkgs.nixlore.dev>
In-Reply-To: <558216.rc3891542651@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.rc3891542651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3892011714
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -69,6 +70,7 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [
>      bun
>      writableTmpDirAsHomeHook
> +    installAgentSkills

adding a 2nd optional param to `installSkill` to fix this.
