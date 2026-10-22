From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: enable strictDeps, enable structuredAttrs
Date: Thu, 22 Oct 2026 08:48:51 +0000
Message-ID: <572954.c6336689830@nixpkgs.nixlore.dev>
In-Reply-To: <572954@nixpkgs.nixlore.dev>
References: <572954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572954#issuecomment-6336689830
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you calculate CA hash ?

I run `nix store make-content-addressed` on the output path, before and after the change.
