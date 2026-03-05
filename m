From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnviewmp: 1.9.10 -> 1.10.3
Date: Thu, 05 Mar 2026 19:44:04 +0000
Message-ID: <496869.c4007327283@nixpkgs.nixlore.dev>
In-Reply-To: <496869@nixpkgs.nixlore.dev>
References: <496869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496869#issuecomment-4007327283
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xnviewmp doesn't appear in my launcher, I have to start it from a shell.

I included a .desktop entry when I packaged this initially, but it might not be linked in your system. Can you ensure that `"/share/applications"` is in `environment.pathsToLink` in your system?
