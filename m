From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pmbootstrap: can't find envkernel.sh
Date: Thu, 26 Mar 2026 04:53:12 +0000
Message-ID: <497134.c4131656667@nixpkgs.nixlore.dev>
In-Reply-To: <497134@nixpkgs.nixlore.dev>
References: <497134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497134#issuecomment-4131656667
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream pmbootstrap package doesn't include envkernel.sh by default as you're supposed to use the git version. That said, packaging the script for nixpkgs shouldn't be impossible. Feel free to submit a pull request :) I have noted this on my todo list as well but I can't promise when I'll look into this
