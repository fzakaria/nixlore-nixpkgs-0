From: "DanielNoord" <DanielNoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove html5lib from check phase dependencies
Date: Wed, 19 Nov 2025 08:06:21 +0000
Message-ID: <463002.c3551324827@nixpkgs.nixlore.dev>
In-Reply-To: <463002@nixpkgs.nixlore.dev>
References: <463002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463002#issuecomment-3551324827
X-GitHub-Login: DanielNoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Is this mergeable if I fix the other occurrence of `html5lib` (for some reason Github didn't show that when I ctrl + F'd).

Even though `3.14` compatibility is fixed Sphinx doesn't need this input anymore (as shown by the PR I linked) so it would be good to clean this up anyway.
