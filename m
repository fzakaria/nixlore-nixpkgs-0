From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNimPackage: enable structuredAttrs by default
Date: Mon, 22 Jun 2026 20:30:14 +0000
Message-ID: <534352.c4772780719@nixpkgs.nixlore.dev>
In-Reply-To: <534352@nixpkgs.nixlore.dev>
References: <534352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534352#issuecomment-4772780719
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the build failure. I'm not familiar with the Nim ecosystem, but is there a reason that tests only run when prefixed with t? That seems strange and like an easy source of bugs.
