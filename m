From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Wed, 20 May 2026 13:36:53 +0000
Message-ID: <428084.c4498947394@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4498947394
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello folks, I thought I'd contribute why I think this feature would be useful for my usecase, as I suspect others will have similar experiences. Apologies if I'm being captain obvious here, but I read above that there's an aspiration for this feature's specification to be driven from user experiences, so I thought I'd share.

I'm using Nix extensively for a non-profit I'm working with, where the entire dev team including myself is made up of volunteers. As such, institutional knowledge retention and dealing with contributor churn is a priority in order to make the project viable over the long term. I've been trying my best to build a zero-config developer UX which can get volunteers setup with as little friction as possible. We use services-flake and process-compose-flake to achieve most of this, however when we then bake VM images to deploy, we then need to re-develop the service definition for NixOS. In our usecase, the utility of this feature would be bridging the divide between running our developer environment where the service-manager is just process-compose running on Linux or MacOS, and then running on systemd via NixOS.
