From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wf-recorder: 0.5.0 -> 0.6.0
Date: Tue, 25 Nov 2025 10:51:54 +0000
Message-ID: <463657.rc2559524981@nixpkgs.nixlore.dev>
In-Reply-To: <463657.patch.6ffeea987a52@nixpkgs.nixlore.dev>
References: <463657@nixpkgs.nixlore.dev> <463657.patch.6ffeea987a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463657#discussion_r2559524981
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wf-recorder/package.nix b/pkgs/by-name/wf/wf-recorder/package.nix

```suggestion
  passthru.updateScript = nix-update-script { };
```

Don't forget to add `nix-update-script` in the attrs on top.
