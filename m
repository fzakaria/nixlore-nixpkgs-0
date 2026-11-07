From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn-berry_3-fetcher: fails to fetch due to Anubis
Date: Sat, 07 Nov 2026 08:18:00 +0000
Message-ID: <584045.c6704397484@nixpkgs.nixlore.dev>
In-Reply-To: <584045@nixpkgs.nixlore.dev>
References: <584045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584045#issuecomment-6704397484
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work for me here:

```
❯ nix-build -A yarn-berry_3-fetcher.yarn-berry-fetcher.src --check
checking outputs of '/nix/store/d79w3qlkm3m5biaa9bkf55r416izdxzn-source.drv'...
structuredAttrs is enabled

trying https://cyberchaos.dev/api/v4/projects/yuka%2Fyarn-berry-fetcher/repository/archive.tar.gz?sha=refs%2Ftags%2F1.3.1
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
100  30601   0  30601   0      0  17906      0           00:01          29149
100  30601   0  30601   0      0  17906      0           00:01          29149
100  30601   0  30601   0      0  17905      0           00:01          29149
unpacking source archive /build/archive.tar.gz?sha=refs%2Ftags%2F1.3.1
/nix/store/80pxg0k91074ck844afycnl82glxjj06-source
```

I heard back that there was some change happening in the config ~2 days ago, can you confirm it is still an issue for you now, and if so, provide a timestamp with a failure?
