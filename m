From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains: update script failure
Date: Thu, 22 Jan 2026 18:30:52 +0000
Message-ID: <482725.c3786033959@nixpkgs.nixlore.dev>
In-Reply-To: <482725@nixpkgs.nixlore.dev>
References: <482725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482725#issuecomment-3786033959
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of `nix-prefetch-url --print-path --unpack --name source --type sha256 'https://github.com/jetbrains/intellij-community/archive/idea/253.30387.90.tar.gz`?

If there is no error, it might have been a temporary network issue, either on your end or JetBrain's, can you then try to re-run the script and see if the error persists?
