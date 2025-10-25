From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 20:42:28 +0000
Message-ID: <455569.c3447757147@nixpkgs.nixlore.dev>
In-Reply-To: <455569@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#issuecomment-3447757147
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this happens if some locale initialisation is done (which is likely in SBCL and not needed for the minimal three-liner nor probably for `env`?)
