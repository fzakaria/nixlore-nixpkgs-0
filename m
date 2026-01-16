From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 04:18:11 +0000
Message-ID: <480103.c3758066960@nixpkgs.nixlore.dev>
In-Reply-To: <480103@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#issuecomment-3758066960
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the one and only use-case is compat with this package, yes please do that.

Should another package require it, we can talk about making it a top-level libtensorflow_2_18-bin or something like that to make it obvious that it's not the standard TF.
