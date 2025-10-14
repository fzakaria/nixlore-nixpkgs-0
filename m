From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: force CMake compatibility
Date: Tue, 14 Oct 2025 19:41:39 +0000
Message-ID: <450433.c3403337615@nixpkgs.nixlore.dev>
In-Reply-To: <450433@nixpkgs.nixlore.dev>
References: <450433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450433#issuecomment-3403337615
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `substituteInPlace --replace-fail` is preferrable over cmake flag. `replace-fail` will start failing on the version bump which finally includes the upstream cmake bump, ensuring it is not forgotten.
