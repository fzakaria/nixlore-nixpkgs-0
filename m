From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix configuration path
Date: Tue, 28 Oct 2025 12:24:00 +0000
Message-ID: <451426.r3388513571@nixpkgs.nixlore.dev>
In-Reply-To: <451426@nixpkgs.nixlore.dev>
References: <451426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451426#pullrequestreview-3388513571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How did you determine that is a fix?

As far as I can see, that value is intentional:

https://github.com/NixOS/nixpkgs/commit/236384f0a16bccf92f030300ff42d4530fbfeddc

It matches what upstream is doing:

https://github.com/xkbcommon/libxkbcommon/blob/9784fa31020eed101ebbcca3fb731a602bc44113/meson.build#L95-L98

Maybe `kmscon` needs patching as suggested in https://github.com/NixOS/nixpkgs/pull/415214#issuecomment-3175173512

Or updating libxkbcommon might help as it references the path change (did not look deeper into it) https://github.com/xkbcommon/libxkbcommon/blob/xkbcommon-1.12.2/NEWS.md
