From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: crashes on startup
Date: Thu, 08 Oct 2026 12:31:13 +0000
Message-ID: <543013.c6059910523@nixpkgs.nixlore.dev>
In-Reply-To: <543013@nixpkgs.nixlore.dev>
References: <543013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543013#issuecomment-6059910523
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this issue is about an old problem that got fixed then.

There's this upstream issue https://github.com/OrcaSlicer/OrcaSlicer/issues/15935 about a crash when slicing, which is my case. The solution is to export `WEBKIT_DISABLE_DMABUF_RENDERER=1` before opening Orca. Maybe a bug in Webkitgtk?
