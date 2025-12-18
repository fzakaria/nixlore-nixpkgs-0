From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: 0-unstable-2025-02-16 -> 0-unstable-2025-11-06
Date: Thu, 18 Dec 2025 00:50:28 +0000
Message-ID: <470901.c3667754462@nixpkgs.nixlore.dev>
In-Reply-To: <470901@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901#issuecomment-3667754462
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: mixing Package.el and elpaca packages leads to undefined behavior with certain packages. I've found that loading magit from elpaca and then packages from package.el leads to some features being not loaded (like being able to go into magit directly from Project.el)

Make sure to be able to disable package.el after loading it from startup or if package.el does leak through and cause issues that you delete it from your user-emacs-directory.
