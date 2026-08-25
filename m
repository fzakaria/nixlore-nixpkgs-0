From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btp-cli: init at 2.116.2
Date: Tue, 25 Aug 2026 11:03:53 +0000
Message-ID: <556101.rc3852313827@nixpkgs.nixlore.dev>
In-Reply-To: <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
References: <556101@nixpkgs.nixlore.dev> <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556101#discussion_r3852313827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btp-cli/manifest.json b/pkgs/by-name/bt/btp-cli/manifest.json
> @@ -0,0 +1,21 @@
> +{
> +  "version": "2.116.2",
> +  "platforms": {
> +    "aarch64-darwin": {
> +      "url": "https://tools.hana.ondemand.com/additional/btp-cli-darwin-arm64-2.116.2.tar.gz",
> +      "sha1": "6316623ed4a228ee038f80957319198c1f0e8e38"

```suggestion
      "hash": "6316623ed4a228ee038f80957319198c1f0e8e38"
```
Please use an sri hash. That can be converted with nix convert-hash
