From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server{,-library}: add update script
Date: Sat, 04 Jul 2026 09:56:54 +0000
Message-ID: <536057.rc3522960002@nixpkgs.nixlore.dev>
In-Reply-To: <536057.patch.399818be8520@nixpkgs.nixlore.dev>
References: <536057@nixpkgs.nixlore.dev> <536057.patch.399818be8520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536057#discussion_r3522960002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/update.sh b/pkgs/by-name/te/technitium-dns-server/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +  exit 0
> +fi
> +
> +# Update library (TechnitiumLibrary repo, tag: dns-server-v${version})
> +update-source-version technitium-dns-server-library "$latestVersion"
> +
> +# Update main package (DnsServer repo, tag: v${version})
> +update-source-version technitium-dns-server "$latestVersion"

```suggestion
update-source-version technitium-dns-server-library "$latestVersion"
update-source-version technitium-dns-server "$latestVersion"
```
