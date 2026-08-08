From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: killed due to invalid signature (aarch64-darwin, macOS 27 Beta 4)
Date: Sat, 08 Aug 2026 11:19:48 +0000
Message-ID: <550300.c5225872802@nixpkgs.nixlore.dev>
In-Reply-To: <550300@nixpkgs.nixlore.dev>
References: <550300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550300#issuecomment-5225872802
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an update PR (#550458) and added a final signing step. Could you check if that fixes the issue for you? Could you also check `opencode-desktop` just to make sure that works on macos27 as well.
