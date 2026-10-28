From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hyprland: 0.56.2 -> 0.57.0
Date: Wed, 28 Oct 2026 14:56:34 +0000
Message-ID: <580006.c6472391292@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006#issuecomment-6472391292
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this PR now and everything is working. The Hyprland process was properly upgraded to RR through rtkit. And I also tested that removing the hyprland input from xdph didn't break anything (I triggered the code path that shells out to `hyprctl`). Will merge this soon unless someone raises an issue.
