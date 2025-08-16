From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: apply patch fixing crash on wayland
Date: Sat, 16 Aug 2025 21:29:52 +0000
Message-ID: <434105.c3193917066@nixpkgs.nixlore.dev>
In-Reply-To: <434105@nixpkgs.nixlore.dev>
References: <434105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434105#issuecomment-3193917066
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.05 doesn't have coin 4.0.4+ yet. If it does update, we'll need to backport this fix. If it had applied cleanly, i'd have just done it - it doesn't hurt on older coin3d. However, seeing as it would need a manual backport, i'll not bother for now until the coin backport is drafted.
