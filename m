From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-rapidocr-onnxruntime
Date: Fri, 24 Oct 2025 05:22:15 +0000
Message-ID: <439898.c3441105166@nixpkgs.nixlore.dev>
In-Reply-To: <439898@nixpkgs.nixlore.dev>
References: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898#issuecomment-3441105166
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean the `doCheck = false` introduced [here](https://github.com/wrvsrx/nixpkgs/commit/f36ece2a4790ef1862708d33aa32c88f77e9bd30) when we bumped to v2.x?

Otherwise, I am not seeing additional tests disabled tests in the old versions of rapidocr-onnxruntime. Running into this now with open-webui build failing.

edit: Oh, deja-vu... I had once submitted this patch https://github.com/NixOS/nixpkgs/pull/382920/files
I think we should apply this to the old v1.4.4 package now.
