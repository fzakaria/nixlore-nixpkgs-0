From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix invalid meta attrs stemming from 'lib' scope creep
Date: Sun, 14 Sep 2025 03:33:26 +0000
Message-ID: <442800.c3289150801@nixpkgs.nixlore.dev>
In-Reply-To: <442800@nixpkgs.nixlore.dev>
References: <442800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442800#issuecomment-3289150801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should maybe float the `version`s into a `let` to avoid introducing `rec`s in the Python ones. Nice to see some real examples of this footgun messing things up.
