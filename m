From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemap: 5.12 -> 5.13
Date: Thu, 23 Oct 2025 03:59:03 +0000
Message-ID: <454630.r3368165348@nixpkgs.nixlore.dev>
In-Reply-To: <454630@nixpkgs.nixlore.dev>
References: <454630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454630#pullrequestreview-3368165348
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and scanned the upstream release notes + diff for changes that would require module changes, all looks good.

On a different note, we might want to fix this at some points

```
[nix-shell:~/.cache/nixpkgs-review/pr-454630]$ ./results/bluemap-x86_64-linux/bin/bluemap -h
Picked up _JAVA_OPTIONS: -Djava.util.prefs.userRoot=/home/h7x4/.config/java
usage: java -jar
            ./../../../../../nix/store/ap368l63b5kdw1zr0xan8h9y4zhwyjzy-Bl
            ueMap-5.13-cli.jar [options]
            
...
```

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
