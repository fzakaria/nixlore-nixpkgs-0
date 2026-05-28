From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Thu, 28 May 2026 22:09:46 +0000
Message-ID: <501051.c4568745307@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#issuecomment-4568745307
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering it again, I believe it would still be good to add an `environmentFile` option as it can be more convenient having all the secrets in a single file and having to set it for each systemd service separately is annoying and error-prone.
