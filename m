From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: v2.14.11 -> v3.1.0
Date: Mon, 25 Aug 2025 19:09:10 +0000
Message-ID: <436692.c3221423295@nixpkgs.nixlore.dev>
In-Reply-To: <436692@nixpkgs.nixlore.dev>
References: <436692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436692#issuecomment-3221423295
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UI is just the web interface that can be summoned with `argocd admin dashboard`. Note that it is not a distinct build, but a derivation that is used as input to the argocd build itself
