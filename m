From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: ensure kernel-doc.py and split-man.pl are executable for patchShebangs
Date: Mon, 04 Aug 2025 10:55:18 +0000
Message-ID: <430879.c3150110158@nixpkgs.nixlore.dev>
In-Reply-To: <430879@nixpkgs.nixlore.dev>
References: <430879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430879#issuecomment-3150110158
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original comment might still be still be relevant as `scripts/kernel-doc.py` is called through the `scripts/kernel-doc` symlink in `installPhase`. In case someone is wondering why we are patching a file we appear not to be using.

Alternatively the code in `installPhase` could be modified to use `scripts/kernel-doc.py` directly.
