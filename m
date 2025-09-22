From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Mon, 22 Sep 2025 13:35:52 +0000
Message-ID: <444622.c3319086481@nixpkgs.nixlore.dev>
In-Reply-To: <444622@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#issuecomment-3319086481
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing, only adding `dontFixup = true;` is sufficient for fixing notarization
