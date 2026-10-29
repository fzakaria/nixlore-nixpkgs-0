From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Thu, 29 Oct 2026 18:23:55 +0000
Message-ID: <580217.r5702897424@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#pullrequestreview-5702897424
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this sounds reasonable, but two questions:
- does it make sense to do this in freecad or would we want to patch coin3d directly, e.g. to adjust a default path it looks in?
- do we actually need/want the so version suffixes here?
