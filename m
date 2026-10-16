From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: add darwin support
Date: Fri, 16 Oct 2026 07:22:47 +0000
Message-ID: <501784.c6210316824@nixpkgs.nixlore.dev>
In-Reply-To: <501784@nixpkgs.nixlore.dev>
References: <501784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501784#issuecomment-6210316824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Havunen I noticed this was closed. Was that intentional? Following SuperSandro2000's comment, I rebased it onto the merged package (now 0.2.3), so it only adds Darwin support. It now builds on aarch64-darwin; the last missing piece was symlinking `gpui-ce` so `gpui_ce_apple`'s build script can find it. I'm happy to reopen it, or leave it if you'd rather handle Darwin support yourself.
