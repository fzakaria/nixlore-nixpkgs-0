From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Rust Tarmageddon (CVE-2025-62518)
Date: Fri, 31 Oct 2025 09:27:10 +0000
Message-ID: <455265.c3472097692@nixpkgs.nixlore.dev>
In-Reply-To: <455265@nixpkgs.nixlore.dev>
References: <455265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455265#issuecomment-3472097692
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked windmill's precise use of tokio-tar and they are only using to generate a workspace **export**, so it does not fall under the attack surface of the CVE. I've removed windmill from the list.
