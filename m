From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.131.0 -> 1.132.0
Date: Tue, 16 Dec 2025 01:06:33 +0000
Message-ID: <471059.c3658252752@nixpkgs.nixlore.dev>
In-Reply-To: <471059@nixpkgs.nixlore.dev>
References: <471059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471059#issuecomment-3658252752
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to do anything here after #471129 got merged?

Nah, we did not even need that, the highest go requirement from vendor/modules in VictoriaMetrics is 1.25.2 right now, which we pass even without patching.

I noticed the error about patching on the victorialogs package and wanted also to provide a fix here (as i also broke it).
Initially i wanted to include that into the next bump, tho transcaffeine was faster here. :slightly_smiling_face:
