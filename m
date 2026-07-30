From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Thu, 30 Jul 2026 02:55:08 +0000
Message-ID: <546761.c5125835755@nixpkgs.nixlore.dev>
In-Reply-To: <546761@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#issuecomment-5125835755
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your change as is could very well break again, e.g. if one of the other dependencies starts propagating setuptools.
