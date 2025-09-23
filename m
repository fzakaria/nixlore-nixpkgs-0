From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kurve: 0.4.0 -> 2.0.0
Date: Tue, 23 Sep 2025 13:34:49 +0000
Message-ID: <445538.r3258053010@nixpkgs.nixlore.dev>
In-Reply-To: <445538@nixpkgs.nixlore.dev>
References: <445538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445538#pullrequestreview-3258053010
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this! Am running 1.1.0 with something similar but didn't get around to write it up as pr. 

When trying your code I needed to add the `-p` as per the comment to correctly build the new `Cava.qml`. 

With plasmoids you always need to restart the computer (to be safe) between rebuilds to invalidate the qt caches 🫠
