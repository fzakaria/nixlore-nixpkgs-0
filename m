From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimplugin-go.nvim
Date: Tue, 06 Jan 2026 00:19:16 +0000
Message-ID: <476883.c3712558220@nixpkgs.nixlore.dev>
In-Reply-To: <476883@nixpkgs.nixlore.dev>
References: <476883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476883#issuecomment-3712558220
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it may have been caused by [#470883](https://github.com/NixOS/nixpkgs/pull/470883) which should be fixed by [#472119](https://github.com/NixOS/nixpkgs/pull/472119) ??

I wouldn't call falling back on an older version fixing it, but it would at least be a workaround until the underlying issues that prevent the plugin from working (in this case, guihua.lua getting packaged) get resolved.
