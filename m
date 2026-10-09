From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gemini-cli_0.47.0_=E2=86=92_0.63.0?=
Date: Fri, 09 Oct 2026 21:47:27 +0000
Message-ID: <572216.c6089807285@nixpkgs.nixlore.dev>
In-Reply-To: <572216@nixpkgs.nixlore.dev>
References: <572216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572216#issuecomment-6089807285
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a maintainer of the `gemini-cli` in nixpkgs anymore, though I used Gemini to create an upstream fix https://github.com/google-gemini/gemini-cli/pull/29700
Upstream code has a bit of a mess with dependencies and fixing that in nixpkgs is painful and what worse breaks after each dep version bump.
The above mentioned PR adds a CI check for that and a direct fix of mismatched deps versions, once it will be included in stable release it should be update by nixpkgs-update bot automatically (if won't be broken somehow else)
