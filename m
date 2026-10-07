From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 07 Oct 2026 07:33:21 +0000
Message-ID: <479909.r5438704376@nixpkgs.nixlore.dev>
In-Reply-To: <479909@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#pullrequestreview-5438704376
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm glad to see ssh-tpm-agent support, but especially with the [security issue](https://github.com/NixOS/nixpkgs/pull/479909#discussion_r4204251191), it'd be great to start with limited privilege agents, and see then how best to integrate that with `services.openssh`.
