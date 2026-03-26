From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: fix nixos test
Date: Thu, 26 Mar 2026 15:02:41 +0000
Message-ID: <503262.rc2995652678@nixpkgs.nixlore.dev>
In-Reply-To: <503262.patch.cc1cf1409c4d@nixpkgs.nixlore.dev>
References: <503262@nixpkgs.nixlore.dev> <503262.patch.cc1cf1409c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503262#discussion_r2995652678
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
> @@ -52,7 +57,8 @@
>      machine.sleep(2)
>      machine.send_key("ctrl-shift-s")
>      machine.sleep(2)
> -    machine.send_chars("/tmp/saved.rps\n")
> +    machine.send_chars("/tmp/saved.rps")

```suggestion
    machine.send_chars("/tmp/saved.rps")
    machine.sleep(2)
```
