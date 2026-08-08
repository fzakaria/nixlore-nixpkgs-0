From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Sat, 08 Aug 2026 14:49:03 +0000
Message-ID: <502310.c5226616395@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#issuecomment-5226616395
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than that, this seems to work perfectly:
```
Checking that Nix store paths of all wrapped programs exist... OK
Checking that all capabilities of all wrapped programs are valid... cap_from_text: Invalid argument
FAIL
The capability cap_foobar+ep is invalid!
Please, check the value of `security.wrappers."garbage".capabilities`.
```
Ty :)
