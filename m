From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Tue, 07 Apr 2026 12:48:36 +0000
Message-ID: <506201.c4199054152@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4199054152
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't seems so:

```log
error: syntax error, unexpected '=', expecting end of file
       at /nix/store/pp3hb2scrq5sdgzjnqiplllpvjwp6pyh-apply-node-db-config.sh:7:11:
            6|
            7| server_url="${1-}"
             |           ^
            8| node_id="${2-}"
```
