From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayagriva: add trespaul as maintainer
Date: Sun, 29 Mar 2026 13:41:14 +0000
Message-ID: <502492.rc3006230327@nixpkgs.nixlore.dev>
In-Reply-To: <502492.patch.0965ae890a2e@nixpkgs.nixlore.dev>
References: <502492@nixpkgs.nixlore.dev> <502492.patch.0965ae890a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502492#discussion_r3006230327
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayagriva/package.nix b/pkgs/by-name/ha/hayagriva/package.nix

I am unsure of the consensus, but IMO its more common to specify the `pname` explicitly since it being the same as `pname` is not always true and adds unnecessary dependency:


```suggestion
    pname = "hayagriva";
    inherit (finalAttrs) version;
```
