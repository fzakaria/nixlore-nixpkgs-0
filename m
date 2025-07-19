From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Sat, 19 Jul 2025 20:37:19 +0000
Message-ID: <426616.c3092559606@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3092559606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also worried that the cleanup commit (the latest one) introduced rebuilds. How can I detect them without `nixpkgs-review`?

See the check list at the bottom of the PR. It has a "Eval Summary" entry. Click the 3 dots and you will go to https://github.com/NixOS/nixpkgs/actions/runs/16392316045?pr=426616. See the changed packages in the summary result.
