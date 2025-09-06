From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: error loading library zvbi; fails to start
Date: Sat, 06 Sep 2025 09:52:27 +0000
Message-ID: <436153.c3261721453@nixpkgs.nixlore.dev>
In-Reply-To: <436153@nixpkgs.nixlore.dev>
References: <436153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436153#issuecomment-3261721453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It maybe tries to read the symlink as a file and fails. Nevertheless I am pretty sure it just be something specific to your configuration as I cannot reproduce this issue and you're the first person reporting such a problem.
