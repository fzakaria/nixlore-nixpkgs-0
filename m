From: "sgomezsal" <sgomezsal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tcia-utils: init at 3.2.1
Date: Mon, 16 Feb 2026 20:31:47 +0000
Message-ID: <491065.c3910407478@nixpkgs.nixlore.dev>
In-Reply-To: <491065@nixpkgs.nixlore.dev>
References: <491065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491065#issuecomment-3910407478
X-GitHub-Login: sgomezsal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @ethancedwards8! I've addressed all your feedback:

- ✅ Split maintainer addition into a separate commit
- ✅ Changed to use `fetchFromGitHub` (the upstream repo doesn't have version tags, so I'm using the specific commit hash that corresponds to v3.2.1)
- ✅ Updated `nativeBuildInputs` → `build-system`
- ✅ Updated `propagatedBuildInputs` → `dependencies`
- ✅ Removed `with lib;` from meta section
- ✅ Added comment explaining why `doCheck = false` (tests require network access to TCIA API and specific credentials)

The package builds successfully on my system. Let me know if there's anything else that needs adjustment!
