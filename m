From: "Sittymin" <Sittymin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Mon, 14 Sep 2026 07:32:30 +0000
Message-ID: <541907.c5660568146@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5660568146
X-GitHub-Login: Sittymin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you installed the `intel-compute-runtime.drivers`?
Like this:
```
hardware.graphics.extraPackages = with pkgs; [
    intel-compute-runtime.drivers
    ...
]
```
