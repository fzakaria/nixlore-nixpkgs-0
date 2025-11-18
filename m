From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: init qBittorrent exporter
Date: Tue, 18 Nov 2025 19:29:43 +0000
Message-ID: <456684.c3549255427@nixpkgs.nixlore.dev>
In-Reply-To: <456684@nixpkgs.nixlore.dev>
References: <456684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456684#issuecomment-3549255427
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a bit long for me to reply because I didn't see a clear path forward. 

Just to be clear: all environment variables can be set via the option `environment`. So there should be no issue to use this module for your setup. What is lacking is specific options for each environment variable. An option is provided however for all required environment variables.

To make things a bit more clear I added some more environment variables to the example section for the option `environment`.

Appreciate your input.

P.s. I have been using this exporter (module) for a while now and it has been working great.
