From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: bump to java 25 & add update script
Date: Wed, 30 Sep 2026 06:30:06 +0000
Message-ID: <566103.rc4141460385@nixpkgs.nixlore.dev>
In-Reply-To: <566103.r5362269950@nixpkgs.nixlore.dev>
References: <566103@nixpkgs.nixlore.dev> <566103.r5362269950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566103#discussion_r4141460385
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j/update.sh b/pkgs/by-name/ne/neo4j/update.sh
> @@ -0,0 +1,16 @@
> [...]
> +new_version="$(
> +  list-git-tags --url=https://github.com/neo4j/neo4j.git |
> +    grep -E '^[0-9]{4}\.[0-9]{2}\.[0-9]+$' |
> +    sort --version-sort |
> +    tail -n1
> +)"
> +
> +update-source-version neo4j "${new_version}"

```suggestion
```

Delete this if you apply the above suggestion
