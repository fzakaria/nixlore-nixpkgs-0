From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] update and fix `scipopt-*` packages
Date: Fri, 12 Dec 2025 18:01:00 +0000
Message-ID: <463827.c3647571153@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827#issuecomment-3647571153
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, it makes sense that Zimpl still won't build on darwin. For now I'll mark it to be a linux-specific package.

I can only guess why `or-tools` fails. Probably their custom patch breaks with SCIP 10... and this even happens on Linux.
