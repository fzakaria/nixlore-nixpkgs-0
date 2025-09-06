From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_{16,17}: fix build
Date: Sat, 06 Sep 2025 16:30:12 +0000
Message-ID: <440320.c3262559695@nixpkgs.nixlore.dev>
In-Reply-To: <440320@nixpkgs.nixlore.dev>
References: <440320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440320#issuecomment-3262559695
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I was looking at python3Packages.ansible-core.

In the meantime there is another approach fixing the build with https://github.com/NixOS/nixpkgs/pull/440655.
The commit message there is more appropriate and does not add `coreutils` and `sed`. Need to look into the exit codes for the `sed` call.

I'll chime in later when in front of a proper keyboard.
