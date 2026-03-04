From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: 2.6.2 -> 3.1.0
Date: Wed, 04 Mar 2026 15:02:52 +0000
Message-ID: <495228.c3998116394@nixpkgs.nixlore.dev>
In-Reply-To: <495228@nixpkgs.nixlore.dev>
References: <495228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495228#issuecomment-3998116394
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯  nom build .#pyprland --print-out-paths
Finished at 20:31:58 after 1s
/nix/store/m609m5g6j1c80a21280l9fzym9p3qxa9-pyprland-3.1.0
```

Got it, the error was due to a missing module `pyprland.plugins.monitors_v0`.
