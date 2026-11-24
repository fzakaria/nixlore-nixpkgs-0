From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.10.2 -> 1.11.0
Date: Tue, 24 Nov 2026 15:20:33 +0000
Message-ID: <587123.rc4682223376@nixpkgs.nixlore.dev>
In-Reply-To: <587123.patch.a8a351bb7922@nixpkgs.nixlore.dev>
References: <587123@nixpkgs.nixlore.dev> <587123.patch.a8a351bb7922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587123#discussion_r4682223376
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix

```suggestion
```

`x86_energy_perf_policy` is not needed anymore since v1.7.0, see
https://github.com/linrunner/TLP/blob/715cae039310e80f662e33fcfdcb959026c1d560/changelog#L508
