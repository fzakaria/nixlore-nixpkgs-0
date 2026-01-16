From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archivers: replace with archives
Date: Fri, 16 Jan 2026 00:45:47 +0000
Message-ID: <480530.c3757548752@nixpkgs.nixlore.dev>
In-Reply-To: <480530@nixpkgs.nixlore.dev>
References: <480530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480530#issuecomment-3757548752
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was aware of this change, thanks for flagging it @Sigmanificient. The problem with https://github.com/mholt/archives it's a library and not a command-line. Last I looked at it, early 2025, I couldn't find a good alternative so I ended up [removing it from my config](https://github.com/kalbasit/soxincfg/commit/4bc8f3d66000847d41005dddbebac220ad592998). Do you know of a good alternative @Sigmanificient, possibly a drop-in replacement? If not, I think I will remove this package instead.
