From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] apptainer: 1.4.3 -> 1.4.4
Date: Wed, 03 Dec 2025 13:05:32 +0000
Message-ID: <467468.c3606765275@nixpkgs.nixlore.dev>
In-Reply-To: <467468@nixpkgs.nixlore.dev>
References: <467468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467468#issuecomment-3606765275
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reported image build failure on aarch64-linux is due to nixpkgs-review-gha's aarch64-linux builder not supporting kvm build.
