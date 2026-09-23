From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add kmscon support
Date: Wed, 23 Sep 2026 14:34:44 +0000
Message-ID: <565314.c5796788615@nixpkgs.nixlore.dev>
In-Reply-To: <565314@nixpkgs.nixlore.dev>
References: <565314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565314#issuecomment-5796788615
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've updated the implementation, `useKmscon` now defaults to services.kmscon.enable, and it also requires kmscon to be enabled and ly no longer installs kmscon seperately

and for `exec`, i kept it because the existing Ly module already used it in `generic.execCmd` it replaces the generated service shell with the actual `ly/kmscon` process
