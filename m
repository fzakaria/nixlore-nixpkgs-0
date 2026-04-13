From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: 2.27.3 -> 2.31.0
Date: Mon, 13 Apr 2026 21:27:21 +0000
Message-ID: <509204.r4102050184@nixpkgs.nixlore.dev>
In-Reply-To: <509204@nixpkgs.nixlore.dev>
References: <509204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509204#pullrequestreview-4102050184
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/437ipkxij8dfv80n5p4z6yhydw36b6kb-telepresence2-k8s-version-test
       Last 4 log lines:
       > FAIL: k8s version mismatch in telepresence2
       >   Hardcoded in Nix: v1.34.2
       >   Found in go.mod:  v1.35.3
       >   Update k8sVersion variable & hash in telepresence2 package
       For full logs, run:
         nix log /nix/store/y37yhl1vgpyn5caqlbxfm5rig93w7i7w-telepresence2-k8s-version-test.drv
```
