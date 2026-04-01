From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Wed, 01 Apr 2026 09:16:15 +0000
Message-ID: <502018.c4168698474@nixpkgs.nixlore.dev>
In-Reply-To: <502018@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#issuecomment-4168698474
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough I still need the extra patch from https://github.com/NixOS/nixpkgs/issues/501949#issuecomment-4103821847 to get 3D examples working. Maybe there is some difference between nixos and non-nixos here? (I'm running non-nixos with wayland)

> Yeah. The build works fine without them, except for batik it seems.

I tried removing it locally and it seemed fine after updating the mitmCache. Maybe worth double-checking? Otherwise we can keep it (arguably better anyway since the customizations in the nixpkgs package probably exist for a reason).
