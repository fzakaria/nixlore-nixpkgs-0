From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpaper: Depend on a barebone version of ffmpeg to reduce closure size
Date: Mon, 09 Feb 2026 17:06:45 +0000
Message-ID: <488736.c3872881636@nixpkgs.nixlore.dev>
In-Reply-To: <488736@nixpkgs.nixlore.dev>
References: <488736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488736#issuecomment-3872881636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit off topic but why is unpaper a direct dependency of paperless-ngx? I can't find a reference to it in its source code and ocrmypdf hard codes the path to the executable.
