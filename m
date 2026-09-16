From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Wed, 16 Sep 2026 12:47:17 +0000
Message-ID: <557198.rc4026159497@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4020955058@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4020955058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4026159497
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libsecret,
> +  glib,
> +}:
> +let
> +  # Visit https://github.com/ProtonDriveApps/sdk/tags to find the versions.
> +  # The additional bun dependencies can be found in client/js/package.json.
> +  jsVersion = "0.21.0";
> +  bunAddPkgs = "'@xmldom/xmldom@^0.9.10' 'exifreader@^4.39.1'";

> 2. `client/js` has no bun.lock

Wouldn't it be better to create a patch for it then?

> therefore I had issues keeping the `outputHash` stable

How did you come to this conclusion? It think it's best to investigate *why* it's happening.

---

I'd also document this thread, since future contributors will likely not look back at this.
