From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: fix web UI build
Date: Thu, 01 Jan 2026 07:11:35 +0000
Message-ID: <475768.c3703353968@nixpkgs.nixlore.dev>
In-Reply-To: <475768@nixpkgs.nixlore.dev>
References: <475768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475768#issuecomment-3703353968
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would do `nodejs = nodejs_22;` though, since it's already merged and there's no node version designation upstream, I'm not reverting this and fix it my way.
