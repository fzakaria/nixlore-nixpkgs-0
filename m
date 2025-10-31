From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.20.0 -> 22.21.1
Date: Fri, 31 Oct 2025 13:09:12 +0000
Message-ID: <454030.c3473023682@nixpkgs.nixlore.dev>
In-Reply-To: <454030@nixpkgs.nixlore.dev>
References: <454030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454030#issuecomment-3473023682
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how the search works, but no it has not been removed from unstable. A more reliable search would be to go to https://hydra.nixos.org/jobset/nixpkgs/trunk, select the first build in the list, and there you can search for job which in my experience is more reliable. The CLI version would be `nix-shell -p hydra-check --run 'hydra-check nodejs_22'`.

There's also the [Nixpkgs Pull Request Tracker](https://nixpk.gs/pr-tracker.html?pr=454030) if you're interested about a specific PR.
