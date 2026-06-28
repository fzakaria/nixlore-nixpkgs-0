From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtubedr: init at 2.10.6
Date: Sun, 28 Jun 2026 23:47:03 +0000
Message-ID: <536072.rc3488729887@nixpkgs.nixlore.dev>
In-Reply-To: <536072.patch.037f2048c049@nixpkgs.nixlore.dev>
References: <536072@nixpkgs.nixlore.dev> <536072.patch.037f2048c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536072#discussion_r3488729887
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/youtubedr/package.nix b/pkgs/by-name/yo/youtubedr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "youtubedr";
> +  version = "2.10.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "kkdai";
> +    repo = "youtube";
> +    rev = "08c2f7c74295b4deb2778e2af5492f0bf4143adc";
> +    sha256 = "sha256-rkkqLBH4P5DMrbfsZwVgBjnQG1/fHdjVL4mU6amYUxM=";

```suggestion
    hash = "sha256-rkkqLBH4P5DMrbfsZwVgBjnQG1/fHdjVL4mU6amYUxM=";
```
SRI hashes are preferred to be used with `hash`
