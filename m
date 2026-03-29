From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Sun, 29 Mar 2026 10:10:30 +0000
Message-ID: <504471.c4149842879@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4149842879
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not aware of any consumers of the wolfssl backend for curl. A naive GitHub code search for [`"wolfsslSupport = true"`](https://github.com/search?q=%22wolfsslSupport+%3D+true%22&type=code) yields zero results (where `= false` yields two!)

Therefore, I think it's okay to drop it for curl.

Edit: the PR that added wolfssl support only mentioned a smaller closure size as the reason: https://github.com/NixOS/nixpkgs/pull/74484
