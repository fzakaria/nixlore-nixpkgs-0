From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Fri, 18 Jul 2025 15:15:52 +0000
Message-ID: <426260.c3089820956@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3089820956
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are quite a few conditionals for older versions in [common-lix.nix](https://github.com/NixOS/nixpkgs/blob/c4ea7e484bd1de914d3b75481d6457bb06c6144e/pkgs/tools/package-management/lix/common-lix.nix) which could be removed along with the old versions. Similar for the nix-eval-jobs source which can always be assumed to be the same as lix if you end up dropping everything below 2.93.
