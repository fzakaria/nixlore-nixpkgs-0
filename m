From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: compile and install contrib GTK3 askpass
Date: Wed, 14 Jan 2026 06:08:32 +0000
Message-ID: <479786.c3747937377@nixpkgs.nixlore.dev>
In-Reply-To: <479786@nixpkgs.nixlore.dev>
References: <479786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479786#issuecomment-3747937377
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple things:

- If we go ahead with this one, this PR should be made against staging.
- I don't think we should because we try to avoid unnecessary dependencies with openssh.

(That being said, this is a nice askpass, and I'm wondering if we can do something like symlinking it in with a separate derivation like your other PR if we'd like it to be a default. I'm just not sure we want to add a gtk3 dependency into minimal, FWIW).
