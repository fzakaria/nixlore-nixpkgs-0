From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: apply patch fixing crash on wayland
Date: Sun, 24 Aug 2025 20:40:30 +0000
Message-ID: <434105.c3218364252@nixpkgs.nixlore.dev>
In-Reply-To: <434105@nixpkgs.nixlore.dev>
References: <434105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434105#issuecomment-3218364252
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

couple notes:
- the video doesn't play for me
- this was never meant to fix rendering issues. The issue fixed here was a hard crash.
- Rendering issues are a new bug. Open a dedicated issue report for that and i can maybe take a look. Be aware though rendering issues can be hardware/driver dependent, it is often not trivial to reproduce those.
