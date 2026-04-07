From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Tue, 07 Apr 2026 13:18:24 +0000
Message-ID: <492142.c4199242811@nixpkgs.nixlore.dev>
In-Reply-To: <492142@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#issuecomment-4199242811
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you help debugging the following error:

~~~
error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
- COQBIN: in `env`: "/nix/store/…-coq-9.0.1/bin/"; in derivation arguments: ""
~~~
