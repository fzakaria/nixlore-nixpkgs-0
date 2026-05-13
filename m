From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Wed, 13 May 2026 04:04:00 +0000
Message-ID: <490489.c4437140109@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-4437140109
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In yaml `foo: {{BAR}}` and `foo: '{{BAR}}'` are equivalent.

I don't see a problem.

Is there an actual error or misbehaviour in your dashboard instance?
