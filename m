From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add overrideStrategy to commonNetworkOptions
Date: Thu, 12 Mar 2026 16:24:44 +0000
Message-ID: <499284.c4048119488@nixpkgs.nixlore.dev>
In-Reply-To: <499284@nixpkgs.nixlore.dev>
References: <499284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499284#issuecomment-4048119488
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now modified the PR to get rid of the IFD, but the behavior doesn't match the label: now it doesn't do automatic checking if there is already an existing unit file so the label `asDropinIfExists` is wrong. I can't rename it though because somehow the unit inherits the existing option through `concreteUnitOptions`
