From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnat16Packages.{gprbuild{,-boot},gnatcoll-core}: fix build
Date: Sat, 23 May 2026 13:50:28 +0000
Message-ID: <523094.c4525550026@nixpkgs.nixlore.dev>
In-Reply-To: <523094@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094#issuecomment-4525550026
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for working on this! I was just stuck with darwin gnat, which it seems like someone else has fixed for me. But regardless, these changes help a lot. The gnatprove failure is because it depends on gpr2 I believe, and if it's flaky, then...

`gnat15Packages.gnatprove` can be fixed on aarch64-linux though, if you want? It's just adding the two aarch64-linux patches from the gnat14 version to the list of patches for gnat 15. Otherwise, I'll build everything locally later and fingers crossed it should be good. Otherwise I'll just fix it later
