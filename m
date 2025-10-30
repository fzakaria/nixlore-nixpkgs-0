From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 24.04.2 -> 25.04.8, fix bash path in shellPath() for trace wrapper
Date: Thu, 30 Oct 2025 12:25:19 +0000
Message-ID: <451971.c3467743009@nixpkgs.nixlore.dev>
In-Reply-To: <451971@nixpkgs.nixlore.dev>
References: <451971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451971#issuecomment-3467743009
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friendly reminder 👋

This PR has been open for 2 weeks. Would appreciate a review when 
someone has time.

Key points:
- Updates nextflow (workflow tool) to latest version
- Fixes `/bin/bash` hardcoded path issue on NixOS
- All CI tests passing + local Darwin build verified
- Small, focused change (~10 lines of actual code)

Happy to address any feedback!
