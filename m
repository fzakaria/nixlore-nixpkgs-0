From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skills-ref: init at 0.1.0-unstable-2026-02-15
Date: Mon, 20 Apr 2026 02:20:30 +0000
Message-ID: <481655.c4277468350@nixpkgs.nixlore.dev>
In-Reply-To: <481655@nixpkgs.nixlore.dev>
References: <481655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481655#issuecomment-4277468350
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This library is intended for demonstration purposes only. It is not meant to be used in production.
> 
> It is fact that other projects do depend on this implementation - even in production. So I would think this does warrant consideration. But can understand hesitancy.

Upstream says they are uncomfortable with others repackaging their code into a library now. We need to honor that.

If a package is added here that needs `skills-ref`, they can vendor it for now.
