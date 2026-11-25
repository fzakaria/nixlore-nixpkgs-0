From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
Date: Wed, 25 Nov 2026 21:16:09 +0000
Message-ID: <539637.c7174842468@nixpkgs.nixlore.dev>
In-Reply-To: <539637@nixpkgs.nixlore.dev>
References: <539637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539637#issuecomment-7174842468
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/5c276f068e28a87b16653886f7ddeda3aba15eb2..afd28505776294e4517ea315c53528445210a119
- Update patch to match the source of https://github.com/clash-verge-rev/clash-verge-rev/blob/6bbe8bd37d4ddde9dc912646f61e15cc679b9103/src-tauri/src/utils/init.rs#L538 since 2.5.2 in #543686
- Move release note from 26.11 to 27.05.
