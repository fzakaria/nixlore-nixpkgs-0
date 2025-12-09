From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: fix build with gcc15
Date: Tue, 09 Dec 2025 08:32:28 +0000
Message-ID: <469221.c3631000020@nixpkgs.nixlore.dev>
In-Reply-To: <469221@nixpkgs.nixlore.dev>
References: <469221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469221#issuecomment-3631000020
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed without changes to recheck ofborg failure:
https://logs.ofborg.org/?key=nixos/nixpkgs.469221&attempt_id=5627114e-88eb-454b-8505-00b1514e3f73
```text
unpacking source archive /nix/store/cd25j8i7484j515jjg5fi9kkbhmlkqvc-source
error: Nix daemon disconnected unexpectedly (maybe it crashed?)
```

---

Push resolved it, but it probably won't build on current `staging` because of hash mismatch in `ucx`: https://github.com/NixOS/nixpkgs/pull/465698#issuecomment-3631194926
