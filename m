From: "bn-jbischko" <bn-jbischko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: Drop default packages from `package` option
Date: Sun, 23 Aug 2026 13:09:46 +0000
Message-ID: <501713.c5386165607@nixpkgs.nixlore.dev>
In-Reply-To: <501713@nixpkgs.nixlore.dev>
References: <501713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501713#issuecomment-5386165607
X-GitHub-Login: bn-jbischko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to remark that change wasn't all too cool. It broke a lot of pre-existing jobs on our jenkins instances, with error messages that were not exactly telling of the underlying cause. May I politely ask for a little nix-warning @ build/mirgration, next time a similar change is made?
