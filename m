From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Rust Tarmageddon (CVE-2025-62518)
Date: Mon, 27 Oct 2025 21:34:41 +0000
Message-ID: <455265.c3453422330@nixpkgs.nixlore.dev>
In-Reply-To: <455265@nixpkgs.nixlore.dev>
References: <455265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455265#issuecomment-3453422330
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlasmaPower Fair point and fully correct. The majority of affected packages here are package managers and thus definitely fall under the relevant attack surface. Notable exceptions are (to my current knowledge) ripgrep-all, tremor-rs and the deltachat family of packages, I'll remove them from the list.
