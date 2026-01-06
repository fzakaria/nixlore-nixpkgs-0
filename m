From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mainsail: fix build by pinning to nodejs_20
Date: Tue, 06 Jan 2026 19:25:38 +0000
Message-ID: <477516.c3716006328@nixpkgs.nixlore.dev>
In-Reply-To: <477516@nixpkgs.nixlore.dev>
References: <477516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477516#issuecomment-3716006328
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like mainsail targets node 20 in their Dockerfile; if we are going to pin a version it should probably be the same as upstream, no?
