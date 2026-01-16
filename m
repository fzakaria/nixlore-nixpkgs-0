From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandhole: move cmake to nativeBuildInputs
Date: Fri, 16 Jan 2026 16:30:58 +0000
Message-ID: <480666.c3760849812@nixpkgs.nixlore.dev>
In-Reply-To: <480666@nixpkgs.nixlore.dev>
References: <480666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480666#issuecomment-3760849812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even more important, it needs to be in the correct one for cross compilation to work at all. Can you add strictDeps = true to make sure that works even when not doing cross?
