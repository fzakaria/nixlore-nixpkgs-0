From: "dhogenson" <dhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Fri, 24 Jul 2026 18:04:12 +0000
Message-ID: <514273.rc3647261670@nixpkgs.nixlore.dev>
In-Reply-To: <514273.rc3646873952@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.rc3646873952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3647261670
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/update.sh b/pkgs/by-name/ob/obscura/update.sh

The Lint failure is a pre existing flake in `markdown-code-runner`s `scenario-preserve-indentation` test ("Broken pipe (os error 32)") and I don't think it's caused by any of my changes. The formatting `nixfmt --check` passes on all my files. Can you rerun the Actions when you get a chance?
