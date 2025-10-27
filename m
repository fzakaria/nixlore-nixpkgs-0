From: "purpleidea" <purpleidea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Mon, 27 Oct 2025 21:27:16 +0000
Message-ID: <453987.c3453402456@nixpkgs.nixlore.dev>
In-Reply-To: <453987@nixpkgs.nixlore.dev>
References: <453987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453987#issuecomment-3453402456
X-GitHub-Login: purpleidea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, main mgmt developer here. AFAICT the issue here is that you're trying to build on golang 1.25 and 1.0.0 is still on 1.24 ... how long can this wait before we do a new release? Git master is already fixed.
