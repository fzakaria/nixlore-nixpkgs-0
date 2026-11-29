From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Sun, 29 Nov 2026 08:09:59 +0000
Message-ID: <588469.c7252927878@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-7252927878
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this commit

4532d848652bf7d6a51d9eeb2233975e9929b8e2

(the first one)

going to work without the commits that come after it? If not they you’d be breaking bisectability (is that a word?)

it would be good to squash them together to ensure one continuous stream of unbroken commits
