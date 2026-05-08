From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Fri, 08 May 2026 18:13:02 +0000
Message-ID: <506201.c4408806290@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4408806290
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mistyttm I'm unsure why this script is still failing:
```log
error: syntax error, unexpected IF, expecting end of file
       at /nix/store/8sbw48jiqlmpyqkbb3z7kx43bm40azd3-apply-node-db-config.sh:7:1:
            6|
            7| if [ "$#" -lt 3 ]; then
             | ^
            8|   echo "usage: tdarr-apply-node-db-config <server-url> <node-id> <node-updates-file> [node-config-path]" >&2
```
