From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity: 1.11.3 -> 1.11.5
Date: Sun, 23 Nov 2025 16:47:24 +0000
Message-ID: <464198.c3568144071@nixpkgs.nixlore.dev>
In-Reply-To: <464198@nixpkgs.nixlore.dev>
References: <464198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464198#issuecomment-3568144071
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, documentation on stuff like SHA256 hurts readability. This script is very small, so this seems like a bit of over-engineering. I like types, but for such simple scripts I really feel like shell scripts are better and more established. Type safety brings no benefit here. It feels clunky to need Node.js machinery just to fetch some URLs and parse JSON. I personally love Python, but that doesn't mean I use it everywhere (it's not the right tool for the job).
