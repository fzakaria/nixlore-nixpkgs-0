From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Mon, 03 Aug 2026 06:53:13 +0000
Message-ID: <548583.c5163228683@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5163228683
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well after looking at frei0r it is on v2.5.1 released December 2 2025 it needs updated to 3.2.1 released last month..... So that kinda needs to happen. Then if it still fails against whatever changes with that we will probably keep the original opencv4 override in mlt and add another override to frei0r to use the same one.
