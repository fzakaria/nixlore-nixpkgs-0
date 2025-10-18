From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add rfeltis
Date: Sat, 18 Oct 2025 22:21:06 +0000
Message-ID: <453318.r3353818110@nixpkgs.nixlore.dev>
In-Reply-To: <453318@nixpkgs.nixlore.dev>
References: <453318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453318#pullrequestreview-3353818110
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome and thank you for joining us!
First things first, make sure to separate your PR commits into separate commits for each task:

- maintainers: add rfeltis  <-- this one should have your addition to maintainer-list only.
- feishin: add maintainer rfeltis <-- this one should have your name addition to feishin
- r2modman: add maintainer rfeltis <-- same as with feishin

I suggested that you take this opportunity and version bump those packages since you care about them. If you do, also add a commit for each version bump:

- feishin: 0.12.6 -> 0.21.2
- r2modman: 3.2.3 -> 3.2.8

Let us know if you need help!
