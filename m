From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 07 Feb 2026 00:41:49 +0000
Message-ID: <487711.c3863186478@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-3863186478
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm about the `--enable-features` thing is interesting. A lot of packages set it right now themselves which is why I set it. To me it sounds like we should really just set as many flags as we can since most users won't set them. If not that then some more time will need to be put into the Wayland integration.
