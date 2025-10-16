From: "cspeardev" <cspeardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 20:15:20 +0000
Message-ID: <452440.c3412684270@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#issuecomment-3412684270
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `vintagestory` package already contains an executable called `vintagestory-server`. What's the difference?

Didn't realize this, but it does. In the executable there is no difference. The main difference would be that this package would have fewer dependencies, and it downloads a much smaller archive on the order of about ~50MB versus ~500MB for the full game with assets, etc., that are not needed on a host acting as a dedicated server. I'm not sure if this would be sufficient to warrant a separate package.
