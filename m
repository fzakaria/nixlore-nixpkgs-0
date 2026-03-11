From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set kexec-path meson option
Date: Wed, 11 Mar 2026 12:46:14 +0000
Message-ID: <498170.c4038978017@nixpkgs.nixlore.dev>
In-Reply-To: <498170@nixpkgs.nixlore.dev>
References: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170#issuecomment-4038978017
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yup i've updated the PR description

Can you include something mentioning this part: 

> kexec has probably only ever worked because of the fallback codepath of shutting down via RB_KEXEC.

So it's understandable why the kexec test still works.
