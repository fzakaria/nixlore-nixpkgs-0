From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Mon, 01 Sep 2025 16:31:56 +0000
Message-ID: <439105.c3242884634@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3242884634
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting.

This doesn't appear in the integration tests for the module, and I was just messing about with them to try and prove it, and they seem to indicate it looks for the cert at `/usr/local/share/ca-certificates/multipass_root_cert.pem` 🤔
