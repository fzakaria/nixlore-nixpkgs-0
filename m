From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Thu, 16 Apr 2026 19:03:54 +0000
Message-ID: <506201.c4262698286@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4262698286
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it:
```log
error: syntax error, unexpected IF, expecting end of file
       at /nix/store/6gjvmxky022rq9dqmcfyhmb75nr29saj-apply-node-db-config.sh:7:1:
            6|
            7| if [ "$#" -lt 3 ]; then
             | ^
            8|   printf '%s\n' 'usage: tdarr-apply-node-db-config <server-url> <node-id> <node-updates-json> [node-config-path]' >&2
```
