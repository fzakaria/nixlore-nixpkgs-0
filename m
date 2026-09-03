From: "MoonsilverTV" <MoonsilverTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.23.1 -> 0.23.2
Date: Thu, 03 Sep 2026 21:07:34 +0000
Message-ID: <559512.rc3928725010@nixpkgs.nixlore.dev>
In-Reply-To: <559512.patch.f2546cdc5f4d@nixpkgs.nixlore.dev>
References: <559512@nixpkgs.nixlore.dev> <559512.patch.f2546cdc5f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559512#discussion_r3928725010
X-GitHub-Login: MoonsilverTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -29,62 +29,41 @@
> [...]
> -      url = "https://s3.amazonaws.com/models.huggingface.co/bert/albert-base-v1-tokenizer.json";
> -      hash = "sha256-biqj1cpMaEG8NqUCgXnLTWPBKZMfoY/OOP2zjOxNKsM=";
> -    };
> -    "bert-base-uncased-vocab.txt" = fetchurl {
> -      url = "https://s3.amazonaws.com/models.huggingface.co/bert/bert-base-uncased-vocab.txt";
> -      hash = "sha256-B+ztN1zsFE0nyQAkHz4zlHjeyVj5L928VR8pXJkgOKM=";
> -    };
> -    "tokenizer-llama3.json" = fetchurl {

this not being in the new test-data list tripped me up, but the reason seems to be that upstream doesn't use this input anymore
