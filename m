From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Tue, 07 Apr 2026 07:13:47 +0000
Message-ID: <506201.c4197188420@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4197188420
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure it does, now I'm getting this:
```log
error: syntax error, unexpected '=', expecting end of file
       at /nix/store/zna0g6g1smzxwwsrksncys9qnf2zjpdr-apply-node-db-config.sh:7:11:
            6|
            7| server_url="${1:?server URL is required}"
             |           ^
            8| node_id="${2:?node id is required}"
```
