From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Wed, 01 Apr 2026 19:14:04 +0000
Message-ID: <494539.c4172402221@nixpkgs.nixlore.dev>
In-Reply-To: <494539@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#issuecomment-4172402221
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though this is supposed to be merged in, this is not working for me, and now i have no workarounds— the branch is gone, `nix-shell -p ddev` has the same problems as below…

```shell
ddev --version
ddev version v1.25.1
```

```shell
docker-buildx version
github.com/docker/buildx v0.31.1 
```

```shell
ddev start
Docker buildx check failed: compose build requires buildx 0.17.0 or later: docker CLI plugin "buildx" not found.
Please install buildx: https://github.com/docker/buildx#installing
```
