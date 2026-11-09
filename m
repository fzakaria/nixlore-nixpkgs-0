From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.3 -> 1.1.4
Date: Mon, 09 Nov 2026 20:28:46 +0000
Message-ID: <568665.c6750648526@nixpkgs.nixlore.dev>
In-Reply-To: <568665@nixpkgs.nixlore.dev>
References: <568665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568665#issuecomment-6750648526
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have good news: I created a small NixOS test that launches FreeCAD which seems to work fine. So the issue is most likely due to some driver mismatch between `/run/opengl-drivers` and FreeCAD.

@GrimmTheShrimp Do you remember whether the issue occured at startup or later?
