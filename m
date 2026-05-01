From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: fix incorrect changelogs
Date: Fri, 01 May 2026 14:45:51 +0000
Message-ID: <514921.rc3173617314@nixpkgs.nixlore.dev>
In-Reply-To: <514921.patch.d3250baefc93@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev> <514921.patch.d3250baefc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921#discussion_r3173617314
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
> @@ -18,7 +18,7 @@ buildMozillaMach rec {
>    };
>  
>    meta = {
> -    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
> +    changelog = "https://www.firefox.com/en-US/firefox/150.0beta/releasenotes/?redirect_source=mozilla-org";

Version is hard-coded, and `?redirect_source` URL param should be removed.
