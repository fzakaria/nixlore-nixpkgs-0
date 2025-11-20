From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supernovas: init at 1.5.0
Date: Thu, 20 Nov 2025 00:33:51 +0000
Message-ID: <437400.c3555214861@nixpkgs.nixlore.dev>
In-Reply-To: <437400@nixpkgs.nixlore.dev>
References: <437400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437400#issuecomment-3555214861
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright @iamanaws, this should be good to go now. I've incorporated the `calceph` plugin as the sensible default, but wired it to be overridden if users want to use a different ephemeris provider library (not that there are any others packaged in nix right now).
