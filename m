From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] glitchtip: add missing pyyaml dependency
Date: Tue, 26 Aug 2025 13:32:48 +0000
Message-ID: <437091.r3155660641@nixpkgs.nixlore.dev>
In-Reply-To: <437091@nixpkgs.nixlore.dev>
References: <437091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437091#pullrequestreview-3155660641
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The correct fix is to expose the extra in the django-allauth package and concat it here. Both things should happen on master and be backported from there.
