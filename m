From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "protobuf: 32.1 -> 33.0"
Date: Sun, 23 Nov 2025 15:40:21 +0000
Message-ID: <462737.c3568089485@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737#issuecomment-3568089485
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, most likely. Currently bisecting from this PR to master, but it looks like it broke when I moved openvino to use the default system protobuf.
