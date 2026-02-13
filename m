From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcs: 1.2.0 -> 1.2.1
Date: Fri, 13 Feb 2026 07:27:50 +0000
Message-ID: <490028.c3895349602@nixpkgs.nixlore.dev>
In-Reply-To: <490028@nixpkgs.nixlore.dev>
References: <490028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490028#issuecomment-3895349602
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- package has no --version command and the --help command output has no version, so can't add versioncheckhook
- don't care about adding an updateScript because the package releases happen every few years.
