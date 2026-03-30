From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: restore tg_owt patches for older version
Date: Mon, 30 Mar 2026 04:43:37 +0000
Message-ID: <504847.c4152128266@nixpkgs.nixlore.dev>
In-Reply-To: <504847@nixpkgs.nixlore.dev>
References: <504847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504847#issuecomment-4152128266
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches don't seem to apply :(
```
error: Cannot build '/nix/store/2yc8zlq10zgx2qmjsjnfpaj45wlvzgyn-tg_owt-0-unstable-2024-06-15.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0fvzhvpj9gcr0mmhg5x8kb151y51hs5h-tg_owt-0-unstable-2024-06-15-dev
         /nix/store/jal1931c6hhg2vivaz75aj6iikg555nx-tg_owt-0-unstable-2024-06-15
       Last 25 log lines:
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/src/pc/test/enable_fake_media.cc b/src/pc/test/enable_fake_media.cc
       > |index 5497c6072..5c10fd8d5 100644
       > |--- a/src/pc/test/enable_fake_media.cc
       > |+++ b/src/pc/test/enable_fake_media.cc
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 2 out of 2 hunks ignored
       > can't find file to patch at input line 545
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/src/pc/test/enable_fake_media.h b/src/pc/test/enable_fake_media.h
       > |index 82c55ad08..5fc339d29 100644
       > |--- a/src/pc/test/enable_fake_media.h
       > |+++ b/src/pc/test/enable_fake_media.h
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run:
         nix log /nix/store/2yc8zlq10zgx2qmjsjnfpaj45wlvzgyn-tg_owt-0-unstable-2024-06-15.drv
error: Cannot build '/nix/store/1mv2avccpngyv1lbnm70pfdcz3i1bia1-kotatogram-desktop-unwrapped-1.4.9-unstable-2024-09-27.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/09flm9fhvzfdvdnnzm23930kayvys7mx-kotatogram-desktop-unwrapped-1.4.9-unstable-2024-09-27
error: Cannot build '/nix/store/p3k6z4ni6v8kfxjcr5l3vl1zj7k58qbp-kotatogram-desktop-1.4.9-unstable-2024-09-27.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1ghqs93c57kg8zdmcv08dhzis25i2826-kotatogram-desktop-1.4.9-unstable-2024-09-27
```
