From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.9.0 -> 4.10.0
Date: Sat, 23 Aug 2025 05:46:37 +0000
Message-ID: <435511.c3216321370@nixpkgs.nixlore.dev>
In-Reply-To: <435511@nixpkgs.nixlore.dev>
References: <435511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435511#issuecomment-3216321370
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `cinny-desktop` on darwin doesn't depend on `webkitgtk`, it also avoids relying on the insecure version of `libsoup`. Maybe we could ship this update first?
