From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildHomeAssistantComponent: reintroduce nativeCheckInputs
Date: Fri, 26 Dec 2025 16:41:08 +0000
Message-ID: <473565.rc2648439499@nixpkgs.nixlore.dev>
In-Reply-To: <473565.patch.6fd9dded2e8e@nixpkgs.nixlore.dev>
References: <473565@nixpkgs.nixlore.dev> <473565.patch.6fd9dded2e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473565#discussion_r2648439499
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
> @@ -23,6 +24,15 @@ buildHomeAssistantComponent rec {
>      hash = "sha256-3qxTigKBZ7maUylx0NCf70tURNUWFpo2TzgxnxqjUpA=";
>    };
>  
> +  patches = [
> +    # This patch is unreleased as of 1.11.1 but has been upstreamed in https://github.com/marcolivierarsenault/moonraker-home-assistant/pull/664
> +    (fetchpatch2 {
> +      name = "bump-deps-pr-664.patch";
> +      url = "https://github.com/marcolivierarsenault/moonraker-home-assistant/commit/17313f62b42a1ea2fa71d9368542ab117adf085a.patch";

That commit is not in the commit history of the repo 🤔 

https://github.com/marcolivierarsenault/moonraker-home-assistant/commit/17313f62b42a1ea2fa71d9368542ab117adf085a

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.
