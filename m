From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Fri, 18 Sep 2026 07:36:05 +0000
Message-ID: <554081.c5726808227@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5726808227
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it was the exact same issue I saw on my Darwin amr64 environment. And it was resolved by not using the Node.js toolchain from Nix (kind of hacky I concede).
