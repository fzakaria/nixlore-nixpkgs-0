From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Wed, 14 Oct 2026 11:03:57 +0000
Message-ID: <573125.rc4269940955@nixpkgs.nixlore.dev>
In-Reply-To: <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4269940955
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/plugins/destinations.nix b/pkgs/by-name/cl/cloudquery/plugins/destinations.nix
> @@ -0,0 +1,24 @@
> [...]
> +    version = "8.8.8";
> +    src = fetchOfficialPlugin {
> +      inherit (fa) pluginType pluginName version;
> +      hash = "sha256-smvaLG5ebq4J8A3C37DUiTNA8B57K0LDEnB8WJsDfuA=";
> +    };
> +    vendorHash = "sha256-7AYf5OpQX0aW8VfVKbzJTK4eHY2qFCmhkdU21cqiQ7k=";
> +    doCheck = false;
> +    # Metadata for discovery and documentation

```suggestion
```
