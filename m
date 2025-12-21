From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-store: init at 2.20.61; sub-store-frontend: init at 2.15.85
Date: Sun, 21 Dec 2025 04:39:28 +0000
Message-ID: <472396.c3678445584@nixpkgs.nixlore.dev>
In-Reply-To: <472396@nixpkgs.nixlore.dev>
References: <472396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472396#issuecomment-3678445584
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please take a moment and answer questions in [`master`/pkgs/README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package).

>> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

IMO yes. ![](https://camo.githubusercontent.com/bcb5ddbd772e95f9dc61a5a894c039460c280eaea141fa2a6a9752e11ce859e1/68747470733a2f2f6170692e737461722d686973746f72792e636f6d2f7376673f7265706f733d7375622d73746f72652d6f72672f7375622d73746f726526747970653d44617465)

>> Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.

https://github.com/sub-store-org/Sub-Store/blob/master/LICENSE

>> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

Hard to say, but since it has hit 8k stars, I guess there are at least five people using it on NixOS.

>> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

The last commit was 5 days ago. https://github.com/sub-store-org/Sub-Store/commit/0875b9778ae2dcdb93f64531d4197c1913883698

>> Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.

Yes.
