From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Wed, 03 Sep 2025 12:45:31 +0000
Message-ID: <439811.c3249104773@nixpkgs.nixlore.dev>
In-Reply-To: <439811@nixpkgs.nixlore.dev>
References: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811#issuecomment-3249104773
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the status on unstable? IIUC it's building on staging-next (https://hydra.nixos.org/build/306522103), indicating it's either something that was resolved in more recent versions of Node.js, or there was another change on unstable that wasn't backported to stable.

With Hydra, on unstable the only `renovate` failure I found is unrelated (https://github.com/NixOS/nixpkgs/issues/426636)

Yes, it's possible that the issue was "fixed" on unstable, before it caused a build failure, and that fix is not backported, but I'm not sure how to find that.
