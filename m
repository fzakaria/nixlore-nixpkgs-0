From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-fhs: support auto-discovery of google-chrome/chromium
Date: Wed, 19 Nov 2025 17:38:05 +0000
Message-ID: <463233.c3553919281@nixpkgs.nixlore.dev>
In-Reply-To: <463233@nixpkgs.nixlore.dev>
References: <463233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463233#issuecomment-3553919281
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, thank you! :beers:

Test method:
1. `NIXPKGS_ALLOW_UNFREE=1 nix profile add --impure nixpkgs/7d433632a78b011ca7335e78a8263addb5505c1e#antigravity-fhs`
2. launched `antigravity` with my project
3. launched the chromium browser in the path by clicking on the chrome icon in the Antigravity toolbar
4. installed the `Antigravity Browser Extension`
5. opened agent chat and provided the following prompt:
`run the dev build with "devbox run dev" and then open a web browser and take a screenshot`
6. click on the link to the `dev page`  (unrelated note: this sometimes crashes, clicking to a different tab and coming back will restore it)
7. click and drag to selected an icon, then add a comment to ask where icon is located in the code base
8. submit comment and submit review button (top right of dev page)
9. model thought about it and was able to locate the icon in the code base

Result:
Pass, see screenshot.

https://github.com/user-attachments/assets/5732c756-716f-497e-ab2f-6612e168d536
