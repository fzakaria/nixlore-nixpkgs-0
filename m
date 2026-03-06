From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 3.7.0 -> 3.7.1
Date: Fri, 06 Mar 2026 09:42:34 +0000
Message-ID: <496865.r3902647066@nixpkgs.nixlore.dev>
In-Reply-To: <496865@nixpkgs.nixlore.dev>
References: <496865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496865#pullrequestreview-3902647066
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> note: versionCheckHook fails because binary reports v3.7.0 despite being built from v3.7.1 source. this issue appears to be not introduced by this bump.

The version is 3.7.1 but not the source as the hashes were not updated and still point to 3.7.0.

```bash
[...]
    tag = "v${finalAttrs.version}";
    hash = "sha256-PiuFlEIEQNsVLLwHVDi+b/ABPyrp4+hnO6JjLGHxWc0=";
  };

  vendorHash = "sha256-eevywU57QoA2K/Fl4XQZwaiyGCiGDrkvAdco6khcInc=";
````
