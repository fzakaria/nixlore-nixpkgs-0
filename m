From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.90.2 -> 1.90.4
Date: Tue, 28 Oct 2025 20:22:30 +0000
Message-ID: <456304.c3458333357@nixpkgs.nixlore.dev>
In-Reply-To: <456304@nixpkgs.nixlore.dev>
References: <456304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456304#issuecomment-3458333357
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale 1.90.4 was [just released](https://github.com/tailscale/tailscale/releases/tag/v1.90.4).

* A deadlock issue no longer occurs in the client when checking for the network to be available.
* [tailscaled](https://tailscale.com/kb/1278/tailscaled) no longer sporadically panics when a [Trusted Platform Module](https://tailscale.com/kb/1596/secure-node-state-storage) (TPM) device is present.
