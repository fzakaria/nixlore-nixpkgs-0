From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: remove compilers from the runtime closure
Date: Sun, 15 Nov 2026 10:58:22 +0000
Message-ID: <583312.r5910343814@nixpkgs.nixlore.dev>
In-Reply-To: <583312@nixpkgs.nixlore.dev>
References: <583312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583312#pullrequestreview-5910343814
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified, thanks!

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/583312/head#rustdesk-flutter

[johnrtitor@build01:~]$ nix path-info -r github:nixos/nixpkgs/refs/pull/583312/head#rustdesk-flutter | grep rustc
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
