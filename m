From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: use system aws-lc
Date: Thu, 29 Oct 2026 20:25:44 +0000
Message-ID: <580571.r5704484122@nixpkgs.nixlore.dev>
In-Reply-To: <580571@nixpkgs.nixlore.dev>
References: <580571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580571#pullrequestreview-5704484122
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great find. I haven't thought about aws-lc so far. It correctly dynamically links on darwin.
The "runtime" package tests all run just fine, the build with unit tests ~~is still running~~ is also successful.

Reviewed-by: Mynacol <Mynacol@users.noreply.github.com>
