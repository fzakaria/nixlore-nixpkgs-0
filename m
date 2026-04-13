From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Mon, 13 Apr 2026 15:53:34 +0000
Message-ID: <427694.c4237781595@nixpkgs.nixlore.dev>
In-Reply-To: <427694@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#issuecomment-4237781595
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth i overlooked a detail and enhanced the tests, so that a specific path is tested for signature, which makes the test more reliable (hello build locally vs substituted)
