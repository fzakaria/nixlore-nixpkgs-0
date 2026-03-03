From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: add tools, use dexdump from androidenv
Date: Tue, 03 Mar 2026 16:38:05 +0000
Message-ID: <488153.c3992229298@nixpkgs.nixlore.dev>
In-Reply-To: <488153@nixpkgs.nixlore.dev>
References: <488153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488153#issuecomment-3992229298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a small cleanup locally to the history and noticed while looking at dexdump that the requirements it wants to download are over 5 GiB big. Can we somehow reduce that and not rely on multiple android-sdk-system-images? I am not familiar with android in nixpkgs, so I cannot really provide much guidance here.
