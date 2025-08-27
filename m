From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: 1.4.1 -> 1.4.5; add update script
Date: Wed, 27 Aug 2025 13:59:36 +0000
Message-ID: <437372.c3228334954@nixpkgs.nixlore.dev>
In-Reply-To: <437372@nixpkgs.nixlore.dev>
References: <437372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437372#issuecomment-3228334954
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that Darwin build fails due to [Gradle daemon being unavailable](https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17257178375/job/48971368884#step:6:593), I think we'll need to enable networking in sandbox for that. Specifically in `jcommand` recipe.

Test already launched: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17269024975/job/49008370297
