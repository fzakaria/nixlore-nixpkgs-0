From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Fri, 21 Nov 2025 21:07:25 +0000
Message-ID: <461605.c3564591346@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3564591346
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With apologies to @mweinelt, the underlying problem isn't a build issue but a runtime issue where the open-webui backend crashes (and is demonstrated via a failing `open-webui.tests`. #463538 is required to fix this.
