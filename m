From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bentopdf: nginx vhost options results in conflicts during eval
Date: Mon, 20 Jul 2026 21:20:59 +0000
Message-ID: <535407.c5027402882@nixpkgs.nixlore.dev>
In-Reply-To: <535407@nixpkgs.nixlore.dev>
References: <535407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535407#issuecomment-5027402882
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am not entirely sure about the implemented
```
      virtualHost = lib.mkOption {
        type = lib.types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
```

as i found weird behavior; like pointed out in https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2774727783
