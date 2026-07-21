From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Squawker-vpn: init at 0.10.1
Date: Tue, 21 Jul 2026 15:39:08 +0000
Message-ID: <511846.r4746333161@nixpkgs.nixlore.dev>
In-Reply-To: <511846@nixpkgs.nixlore.dev>
References: <511846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511846#pullrequestreview-4746333161
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try running the GUI app? I think it would fail to launch, since it can't find the libraries it needs. To fix, add `autoPatchelfHook` to `nativeBuildInputs` and the required libraries (glib, webkitgtk, etc.) to `buildInputs`.
