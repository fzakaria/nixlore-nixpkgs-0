From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzdata: fails to build on or after 2026-11-01
Date: Mon, 02 Nov 2026 22:09:53 +0000
Message-ID: <582038.c6589723410@nixpkgs.nixlore.dev>
In-Reply-To: <582038@nixpkgs.nixlore.dev>
References: <582038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582038#issuecomment-6589723410
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other potential solutions

- As suggested by @trofi https://github.com/NixOS/nixpkgs/pull/582265#issuecomment-6589507902 Paul Eggert's suggested fix getting the release date from `NEWS`
- Using the mtime from `NEWS` or `version`
