From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.copyous: fix dependencies
Date: Thu, 05 Mar 2026 11:55:34 +0000
Message-ID: <469919.c4004535598@nixpkgs.nixlore.dev>
In-Reply-To: <469919@nixpkgs.nixlore.dev>
References: <469919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469919#issuecomment-4004535598
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK this is an upstream issue with libgda6. Overriding the package, like described in the issue, to use libgda5 works

https://github.com/boerdereinar/copyous/issues/67
