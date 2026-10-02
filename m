From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 11:14:05 +0000
Message-ID: <568905.c5951099808@nixpkgs.nixlore.dev>
In-Reply-To: <568905@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#issuecomment-5951099808
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64? @delafthi ?

Weird, builds fine on nix-community aarch64-linux builder.

```
[johnrtitor@build05:~]$ nix build github:nixos/nixpkgs/refs/pull/568905/merge#cline --print-out-paths
/nix/store/8z900fy2bqir36jsif5s5pkni0j74qyf-cline-3.0.65
```

@GaetanLepage could you try as well?
