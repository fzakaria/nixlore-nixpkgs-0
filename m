From: "Lukezi104" <Lukezi104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-calculator: add glib-networking
Date: Mon, 31 Aug 2026 13:58:26 +0000
Message-ID: <558373.c5479428486@nixpkgs.nixlore.dev>
In-Reply-To: <558373@nixpkgs.nixlore.dev>
References: <558373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558373#issuecomment-5479428486
X-GitHub-Login: Lukezi104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested commit `ff0b37d5cd848f50e2dacc795552916eb8f8087c` on x86_64-linux (NixOS 26.05, Niri with Noctalia) using a fresh `XDG_CACHE_HOME`. All four exchange-rate files downloaded successfully, GIO selected `GTlsBackendGnutls`, and the previous `TLS support is not available` errors did not occur. I also tested several common currency conversions in the GUI, and they worked as expected. Fix confirmed. Thanks for the fix and your hard work!

AI disclosure: OpenAI Codex assisted with building the PR version and checking the runtime logs. I manually verified the currency conversions in the GUI.
