From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm_1_9: 1.9.2 -> 1.9.3, kanidm_1_8: mark insecure, kanidm_1_7: drop
Date: Thu, 30 Apr 2026 06:55:16 +0000
Message-ID: <514939.rc3166145551@nixpkgs.nixlore.dev>
In-Reply-To: <514939.patch.a28c101b834d@nixpkgs.nixlore.dev>
References: <514939@nixpkgs.nixlore.dev> <514939.patch.a28c101b834d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514939#discussion_r3166145551
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -45,7 +45,7 @@
>        # so users choosing to allow don't have to rebuild them every time.
>        permittedInsecurePackages = [
>          "olm-3.2.16" # see PR #347899
> -        "kanidm_1_7-1.7.4"
> +        "kanidm_1_8-1.8.6"
>          "kanidmWithSecretProvisioning_1_7-1.7.4"

```suggestion
        "kanidmWithSecretProvisioning_1_8-1.8.6"
```

This needs to be changed there then too.
