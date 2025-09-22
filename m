From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Mon, 22 Sep 2025 13:40:20 +0000
Message-ID: <444622.c3319111628@nixpkgs.nixlore.dev>
In-Reply-To: <444622@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#issuecomment-3319111628
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not on my side, the driver errors out if you dont remove those extra embedding profiles, if you checkout this pr right now and do a `find . -name '*.app' -exec codesign -v -vv {} \;` in the result folder you will see everything maintains its signature except for the plist files, which are okay to change
