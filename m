From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.astral-sh.ty: init at 2026.14.0
Date: Wed, 18 Feb 2026 19:29:17 +0000
Message-ID: <491775.c3922749667@nixpkgs.nixlore.dev>
In-Reply-To: <491775@nixpkgs.nixlore.dev>
References: <491775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491775#issuecomment-3922749667
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra The extension should not be architecture-specific (it may or may not bundle a prebuilt x86_64 executable of Ty, not sure, but I don't think that matters either way because see "prebuilt").

It rather looks like the infrastructure is having a moment.
