From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild-structured-log-viewer: fix darwin build
Date: Mon, 16 Feb 2026 22:46:01 +0000
Message-ID: <491047.c3910815048@nixpkgs.nixlore.dev>
In-Reply-To: <491047@nixpkgs.nixlore.dev>
References: <491047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491047#issuecomment-3910815048
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having this applied for all packages by default would be nice but lgtm for now

Yeah, I think that should be possible to do via the nuget fetch overrides.  We could nuke all of Avalonia.BuildServices, which is their closed-source telemetry package.  That's a bit more of an opinionated change, so I'll do it in a separate PR at some point.
