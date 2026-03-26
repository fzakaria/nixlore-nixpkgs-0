From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 16:31:58 +0000
Message-ID: <503470.c4136435413@nixpkgs.nixlore.dev>
In-Reply-To: <503470@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#issuecomment-4136435413
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we’d need to bit‐for‐bit match the upstream reproducible builds for privacy‐sensitive browsers like this. That probably means not devendoring libraries, and if it gets to the point of needing a specific compiler version that upstream uses and that we don’t have, it probably won’t be maintainable.
