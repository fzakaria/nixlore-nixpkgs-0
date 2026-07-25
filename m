From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: 1.11.7 -> 1.11.8
Date: Sat, 25 Jul 2026 11:10:39 +0000
Message-ID: <545567.c5078269391@nixpkgs.nixlore.dev>
In-Reply-To: <545567@nixpkgs.nixlore.dev>
References: <545567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545567#issuecomment-5078269391
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes a build error that I'm surprised went under the radar seeing the last change to octoprint was 4 weeks ago. This had to do with setuptools and python 3.14 I believe, and downgrading to 3.13 seems to work fine. Also some of the dependencies being from 2021 versions kinda worries me a little :/
