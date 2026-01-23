From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Fri, 23 Jan 2026 09:39:32 +0000
Message-ID: <481461.c3789323415@nixpkgs.nixlore.dev>
In-Reply-To: <481461@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#issuecomment-3789323415
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC each nodejs release had a certain npm version pinned, no?
If this is a property we want to keep then this may be a better approach. That's basically what I wanted to get at with

> IIRC it's recommended to always ship the npm version that's bundled with nodejs
