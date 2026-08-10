From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/linkding: add options to configure process and thread counts
Date: Mon, 10 Aug 2026 21:58:58 +0000
Message-ID: <541090.c5246511816@nixpkgs.nixlore.dev>
In-Reply-To: <541090@nixpkgs.nixlore.dev>
References: <541090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541090#issuecomment-5246511816
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this not using services.uwsgi?

This was a consideration in the original implementation of the linkding service. I need to dig into my notes to remember why I landed on the other side of this and chose to encapsulate the uswgi dependency in the service
