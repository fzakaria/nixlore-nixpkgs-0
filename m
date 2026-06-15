From: "cielavenir" <cielavenir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: cannot pull image if credential-helper exists in current directory
Date: Mon, 15 Jun 2026 02:36:57 +0000
Message-ID: <530304.c4704029243@nixpkgs.nixlore.dev>
In-Reply-To: <530304@nixpkgs.nixlore.dev>
References: <530304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530304#issuecomment-4704029243
X-GitHub-Login: cielavenir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s My attempt on https://github.com/NixOS/nixpkgs/pull/530305 did not work, but still could you take a look at this issue? With exec.ErrDot this is just an error, but without ErrDot mechanisms this can cause unexpected executable being executed, which is security vulnerability
