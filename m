From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Sat, 28 Nov 2026 14:51:05 +0000
Message-ID: <571896.c7240985023@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-7240985023
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where the bump goes. ...

The reason I suggested it as a follow up is, the bump is seemingly unrelated to the main thing this PR fixes and I want to see it land faster.

> The cutoff. Keep 152 which leaves the 151.x outputs as they are on master ...

I suggested 151 because it is the natural threshold and 151.x outputs are going to be rebuilt in any case (due to `installPhase` change).
